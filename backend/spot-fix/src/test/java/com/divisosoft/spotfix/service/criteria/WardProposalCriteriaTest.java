package com.divisosoft.spotfix.service.criteria;

import static org.assertj.core.api.Assertions.assertThat;

import java.util.Objects;
import java.util.function.BiFunction;
import java.util.function.Function;
import org.assertj.core.api.Condition;
import org.junit.jupiter.api.Test;

class WardProposalCriteriaTest {

    @Test
    void newWardProposalCriteriaHasAllFiltersNullTest() {
        var wardProposalCriteria = new WardProposalCriteria();
        assertThat(wardProposalCriteria).is(criteriaFiltersAre(Objects::isNull));
    }

    @Test
    void wardProposalCriteriaFluentMethodsCreatesFiltersTest() {
        var wardProposalCriteria = new WardProposalCriteria();

        setAllFilters(wardProposalCriteria);

        assertThat(wardProposalCriteria).is(criteriaFiltersAre(Objects::nonNull));
    }

    @Test
    void wardProposalCriteriaCopyCreatesNullFilterTest() {
        var wardProposalCriteria = new WardProposalCriteria();
        var copy = wardProposalCriteria.copy();

        assertThat(wardProposalCriteria).satisfies(
            criteria ->
                assertThat(criteria).is(copyFiltersAre(copy, (a, b) -> a == null || a instanceof Boolean ? a == b : a != b && a.equals(b))),
            criteria -> assertThat(criteria).isEqualTo(copy),
            criteria -> assertThat(criteria).hasSameHashCodeAs(copy)
        );

        assertThat(copy).satisfies(
            criteria -> assertThat(criteria).is(criteriaFiltersAre(Objects::isNull)),
            criteria -> assertThat(criteria).isEqualTo(wardProposalCriteria)
        );
    }

    @Test
    void wardProposalCriteriaCopyDuplicatesEveryExistingFilterTest() {
        var wardProposalCriteria = new WardProposalCriteria();
        setAllFilters(wardProposalCriteria);

        var copy = wardProposalCriteria.copy();

        assertThat(wardProposalCriteria).satisfies(
            criteria ->
                assertThat(criteria).is(copyFiltersAre(copy, (a, b) -> a == null || a instanceof Boolean ? a == b : a != b && a.equals(b))),
            criteria -> assertThat(criteria).isEqualTo(copy),
            criteria -> assertThat(criteria).hasSameHashCodeAs(copy)
        );

        assertThat(copy).satisfies(
            criteria -> assertThat(criteria).is(criteriaFiltersAre(Objects::nonNull)),
            criteria -> assertThat(criteria).isEqualTo(wardProposalCriteria)
        );
    }

    @Test
    void toStringVerifier() {
        var wardProposalCriteria = new WardProposalCriteria();

        assertThat(wardProposalCriteria).hasToString("WardProposalCriteria{}");
    }

    private static void setAllFilters(WardProposalCriteria wardProposalCriteria) {
        wardProposalCriteria.id();
        wardProposalCriteria.title();
        wardProposalCriteria.category();
        wardProposalCriteria.estimatedCost();
        wardProposalCriteria.status();
        wardProposalCriteria.wardSabhaEligible();
        wardProposalCriteria.supportCount();
        wardProposalCriteria.createdDate();
        wardProposalCriteria.deadline();
        wardProposalCriteria.wardId();
        wardProposalCriteria.proposerId();
        wardProposalCriteria.distinct();
    }

    private static Condition<WardProposalCriteria> criteriaFiltersAre(Function<Object, Boolean> condition) {
        return new Condition<>(
            criteria ->
                condition.apply(criteria.getId()) &&
                condition.apply(criteria.getTitle()) &&
                condition.apply(criteria.getCategory()) &&
                condition.apply(criteria.getEstimatedCost()) &&
                condition.apply(criteria.getStatus()) &&
                condition.apply(criteria.getWardSabhaEligible()) &&
                condition.apply(criteria.getSupportCount()) &&
                condition.apply(criteria.getCreatedDate()) &&
                condition.apply(criteria.getDeadline()) &&
                condition.apply(criteria.getWardId()) &&
                condition.apply(criteria.getProposerId()) &&
                condition.apply(criteria.getDistinct()),
            "every filter matches"
        );
    }

    private static Condition<WardProposalCriteria> copyFiltersAre(
        WardProposalCriteria copy,
        BiFunction<Object, Object, Boolean> condition
    ) {
        return new Condition<>(
            criteria ->
                condition.apply(criteria.getId(), copy.getId()) &&
                condition.apply(criteria.getTitle(), copy.getTitle()) &&
                condition.apply(criteria.getCategory(), copy.getCategory()) &&
                condition.apply(criteria.getEstimatedCost(), copy.getEstimatedCost()) &&
                condition.apply(criteria.getStatus(), copy.getStatus()) &&
                condition.apply(criteria.getWardSabhaEligible(), copy.getWardSabhaEligible()) &&
                condition.apply(criteria.getSupportCount(), copy.getSupportCount()) &&
                condition.apply(criteria.getCreatedDate(), copy.getCreatedDate()) &&
                condition.apply(criteria.getDeadline(), copy.getDeadline()) &&
                condition.apply(criteria.getWardId(), copy.getWardId()) &&
                condition.apply(criteria.getProposerId(), copy.getProposerId()) &&
                condition.apply(criteria.getDistinct(), copy.getDistinct()),
            "every filter matches"
        );
    }
}
