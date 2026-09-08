package com.divisosoft.spotfix.service.criteria;

import static org.assertj.core.api.Assertions.assertThat;

import java.util.Objects;
import java.util.function.BiFunction;
import java.util.function.Function;
import org.assertj.core.api.Condition;
import org.junit.jupiter.api.Test;

class WardMemberRatingCriteriaTest {

    @Test
    void newWardMemberRatingCriteriaHasAllFiltersNullTest() {
        var wardMemberRatingCriteria = new WardMemberRatingCriteria();
        assertThat(wardMemberRatingCriteria).is(criteriaFiltersAre(Objects::isNull));
    }

    @Test
    void wardMemberRatingCriteriaFluentMethodsCreatesFiltersTest() {
        var wardMemberRatingCriteria = new WardMemberRatingCriteria();

        setAllFilters(wardMemberRatingCriteria);

        assertThat(wardMemberRatingCriteria).is(criteriaFiltersAre(Objects::nonNull));
    }

    @Test
    void wardMemberRatingCriteriaCopyCreatesNullFilterTest() {
        var wardMemberRatingCriteria = new WardMemberRatingCriteria();
        var copy = wardMemberRatingCriteria.copy();

        assertThat(wardMemberRatingCriteria).satisfies(
            criteria ->
                assertThat(criteria).is(copyFiltersAre(copy, (a, b) -> a == null || a instanceof Boolean ? a == b : a != b && a.equals(b))),
            criteria -> assertThat(criteria).isEqualTo(copy),
            criteria -> assertThat(criteria).hasSameHashCodeAs(copy)
        );

        assertThat(copy).satisfies(
            criteria -> assertThat(criteria).is(criteriaFiltersAre(Objects::isNull)),
            criteria -> assertThat(criteria).isEqualTo(wardMemberRatingCriteria)
        );
    }

    @Test
    void wardMemberRatingCriteriaCopyDuplicatesEveryExistingFilterTest() {
        var wardMemberRatingCriteria = new WardMemberRatingCriteria();
        setAllFilters(wardMemberRatingCriteria);

        var copy = wardMemberRatingCriteria.copy();

        assertThat(wardMemberRatingCriteria).satisfies(
            criteria ->
                assertThat(criteria).is(copyFiltersAre(copy, (a, b) -> a == null || a instanceof Boolean ? a == b : a != b && a.equals(b))),
            criteria -> assertThat(criteria).isEqualTo(copy),
            criteria -> assertThat(criteria).hasSameHashCodeAs(copy)
        );

        assertThat(copy).satisfies(
            criteria -> assertThat(criteria).is(criteriaFiltersAre(Objects::nonNull)),
            criteria -> assertThat(criteria).isEqualTo(wardMemberRatingCriteria)
        );
    }

    @Test
    void toStringVerifier() {
        var wardMemberRatingCriteria = new WardMemberRatingCriteria();

        assertThat(wardMemberRatingCriteria).hasToString("WardMemberRatingCriteria{}");
    }

    private static void setAllFilters(WardMemberRatingCriteria wardMemberRatingCriteria) {
        wardMemberRatingCriteria.id();
        wardMemberRatingCriteria.ratingScore();
        wardMemberRatingCriteria.responsivenessScore();
        wardMemberRatingCriteria.executionScore();
        wardMemberRatingCriteria.createdDate();
        wardMemberRatingCriteria.wardTenureId();
        wardMemberRatingCriteria.citizenId();
        wardMemberRatingCriteria.distinct();
    }

    private static Condition<WardMemberRatingCriteria> criteriaFiltersAre(Function<Object, Boolean> condition) {
        return new Condition<>(
            criteria ->
                condition.apply(criteria.getId()) &&
                condition.apply(criteria.getRatingScore()) &&
                condition.apply(criteria.getResponsivenessScore()) &&
                condition.apply(criteria.getExecutionScore()) &&
                condition.apply(criteria.getCreatedDate()) &&
                condition.apply(criteria.getWardTenureId()) &&
                condition.apply(criteria.getCitizenId()) &&
                condition.apply(criteria.getDistinct()),
            "every filter matches"
        );
    }

    private static Condition<WardMemberRatingCriteria> copyFiltersAre(
        WardMemberRatingCriteria copy,
        BiFunction<Object, Object, Boolean> condition
    ) {
        return new Condition<>(
            criteria ->
                condition.apply(criteria.getId(), copy.getId()) &&
                condition.apply(criteria.getRatingScore(), copy.getRatingScore()) &&
                condition.apply(criteria.getResponsivenessScore(), copy.getResponsivenessScore()) &&
                condition.apply(criteria.getExecutionScore(), copy.getExecutionScore()) &&
                condition.apply(criteria.getCreatedDate(), copy.getCreatedDate()) &&
                condition.apply(criteria.getWardTenureId(), copy.getWardTenureId()) &&
                condition.apply(criteria.getCitizenId(), copy.getCitizenId()) &&
                condition.apply(criteria.getDistinct(), copy.getDistinct()),
            "every filter matches"
        );
    }
}
