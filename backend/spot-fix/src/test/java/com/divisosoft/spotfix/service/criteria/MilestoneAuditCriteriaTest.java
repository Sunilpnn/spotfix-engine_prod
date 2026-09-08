package com.divisosoft.spotfix.service.criteria;

import static org.assertj.core.api.Assertions.assertThat;

import java.util.Objects;
import java.util.function.BiFunction;
import java.util.function.Function;
import org.assertj.core.api.Condition;
import org.junit.jupiter.api.Test;

class MilestoneAuditCriteriaTest {

    @Test
    void newMilestoneAuditCriteriaHasAllFiltersNullTest() {
        var milestoneAuditCriteria = new MilestoneAuditCriteria();
        assertThat(milestoneAuditCriteria).is(criteriaFiltersAre(Objects::isNull));
    }

    @Test
    void milestoneAuditCriteriaFluentMethodsCreatesFiltersTest() {
        var milestoneAuditCriteria = new MilestoneAuditCriteria();

        setAllFilters(milestoneAuditCriteria);

        assertThat(milestoneAuditCriteria).is(criteriaFiltersAre(Objects::nonNull));
    }

    @Test
    void milestoneAuditCriteriaCopyCreatesNullFilterTest() {
        var milestoneAuditCriteria = new MilestoneAuditCriteria();
        var copy = milestoneAuditCriteria.copy();

        assertThat(milestoneAuditCriteria).satisfies(
            criteria ->
                assertThat(criteria).is(copyFiltersAre(copy, (a, b) -> a == null || a instanceof Boolean ? a == b : a != b && a.equals(b))),
            criteria -> assertThat(criteria).isEqualTo(copy),
            criteria -> assertThat(criteria).hasSameHashCodeAs(copy)
        );

        assertThat(copy).satisfies(
            criteria -> assertThat(criteria).is(criteriaFiltersAre(Objects::isNull)),
            criteria -> assertThat(criteria).isEqualTo(milestoneAuditCriteria)
        );
    }

    @Test
    void milestoneAuditCriteriaCopyDuplicatesEveryExistingFilterTest() {
        var milestoneAuditCriteria = new MilestoneAuditCriteria();
        setAllFilters(milestoneAuditCriteria);

        var copy = milestoneAuditCriteria.copy();

        assertThat(milestoneAuditCriteria).satisfies(
            criteria ->
                assertThat(criteria).is(copyFiltersAre(copy, (a, b) -> a == null || a instanceof Boolean ? a == b : a != b && a.equals(b))),
            criteria -> assertThat(criteria).isEqualTo(copy),
            criteria -> assertThat(criteria).hasSameHashCodeAs(copy)
        );

        assertThat(copy).satisfies(
            criteria -> assertThat(criteria).is(criteriaFiltersAre(Objects::nonNull)),
            criteria -> assertThat(criteria).isEqualTo(milestoneAuditCriteria)
        );
    }

    @Test
    void toStringVerifier() {
        var milestoneAuditCriteria = new MilestoneAuditCriteria();

        assertThat(milestoneAuditCriteria).hasToString("MilestoneAuditCriteria{}");
    }

    private static void setAllFilters(MilestoneAuditCriteria milestoneAuditCriteria) {
        milestoneAuditCriteria.id();
        milestoneAuditCriteria.verifiedMilestone();
        milestoneAuditCriteria.isSatisfactory();
        milestoneAuditCriteria.auditDate();
        milestoneAuditCriteria.latitude();
        milestoneAuditCriteria.longitude();
        milestoneAuditCriteria.workPlanId();
        milestoneAuditCriteria.auditorId();
        milestoneAuditCriteria.distinct();
    }

    private static Condition<MilestoneAuditCriteria> criteriaFiltersAre(Function<Object, Boolean> condition) {
        return new Condition<>(
            criteria ->
                condition.apply(criteria.getId()) &&
                condition.apply(criteria.getVerifiedMilestone()) &&
                condition.apply(criteria.getIsSatisfactory()) &&
                condition.apply(criteria.getAuditDate()) &&
                condition.apply(criteria.getLatitude()) &&
                condition.apply(criteria.getLongitude()) &&
                condition.apply(criteria.getWorkPlanId()) &&
                condition.apply(criteria.getAuditorId()) &&
                condition.apply(criteria.getDistinct()),
            "every filter matches"
        );
    }

    private static Condition<MilestoneAuditCriteria> copyFiltersAre(
        MilestoneAuditCriteria copy,
        BiFunction<Object, Object, Boolean> condition
    ) {
        return new Condition<>(
            criteria ->
                condition.apply(criteria.getId(), copy.getId()) &&
                condition.apply(criteria.getVerifiedMilestone(), copy.getVerifiedMilestone()) &&
                condition.apply(criteria.getIsSatisfactory(), copy.getIsSatisfactory()) &&
                condition.apply(criteria.getAuditDate(), copy.getAuditDate()) &&
                condition.apply(criteria.getLatitude(), copy.getLatitude()) &&
                condition.apply(criteria.getLongitude(), copy.getLongitude()) &&
                condition.apply(criteria.getWorkPlanId(), copy.getWorkPlanId()) &&
                condition.apply(criteria.getAuditorId(), copy.getAuditorId()) &&
                condition.apply(criteria.getDistinct(), copy.getDistinct()),
            "every filter matches"
        );
    }
}
