package com.divisosoft.spotfix.service.criteria;

import static org.assertj.core.api.Assertions.assertThat;

import java.util.Objects;
import java.util.function.BiFunction;
import java.util.function.Function;
import org.assertj.core.api.Condition;
import org.junit.jupiter.api.Test;

class ProxyDelegationCriteriaTest {

    @Test
    void newProxyDelegationCriteriaHasAllFiltersNullTest() {
        var proxyDelegationCriteria = new ProxyDelegationCriteria();
        assertThat(proxyDelegationCriteria).is(criteriaFiltersAre(Objects::isNull));
    }

    @Test
    void proxyDelegationCriteriaFluentMethodsCreatesFiltersTest() {
        var proxyDelegationCriteria = new ProxyDelegationCriteria();

        setAllFilters(proxyDelegationCriteria);

        assertThat(proxyDelegationCriteria).is(criteriaFiltersAre(Objects::nonNull));
    }

    @Test
    void proxyDelegationCriteriaCopyCreatesNullFilterTest() {
        var proxyDelegationCriteria = new ProxyDelegationCriteria();
        var copy = proxyDelegationCriteria.copy();

        assertThat(proxyDelegationCriteria).satisfies(
            criteria ->
                assertThat(criteria).is(copyFiltersAre(copy, (a, b) -> a == null || a instanceof Boolean ? a == b : a != b && a.equals(b))),
            criteria -> assertThat(criteria).isEqualTo(copy),
            criteria -> assertThat(criteria).hasSameHashCodeAs(copy)
        );

        assertThat(copy).satisfies(
            criteria -> assertThat(criteria).is(criteriaFiltersAre(Objects::isNull)),
            criteria -> assertThat(criteria).isEqualTo(proxyDelegationCriteria)
        );
    }

    @Test
    void proxyDelegationCriteriaCopyDuplicatesEveryExistingFilterTest() {
        var proxyDelegationCriteria = new ProxyDelegationCriteria();
        setAllFilters(proxyDelegationCriteria);

        var copy = proxyDelegationCriteria.copy();

        assertThat(proxyDelegationCriteria).satisfies(
            criteria ->
                assertThat(criteria).is(copyFiltersAre(copy, (a, b) -> a == null || a instanceof Boolean ? a == b : a != b && a.equals(b))),
            criteria -> assertThat(criteria).isEqualTo(copy),
            criteria -> assertThat(criteria).hasSameHashCodeAs(copy)
        );

        assertThat(copy).satisfies(
            criteria -> assertThat(criteria).is(criteriaFiltersAre(Objects::nonNull)),
            criteria -> assertThat(criteria).isEqualTo(proxyDelegationCriteria)
        );
    }

    @Test
    void toStringVerifier() {
        var proxyDelegationCriteria = new ProxyDelegationCriteria();

        assertThat(proxyDelegationCriteria).hasToString("ProxyDelegationCriteria{}");
    }

    private static void setAllFilters(ProxyDelegationCriteria proxyDelegationCriteria) {
        proxyDelegationCriteria.id();
        proxyDelegationCriteria.scope();
        proxyDelegationCriteria.category();
        proxyDelegationCriteria.delegatedDate();
        proxyDelegationCriteria.expiryDate();
        proxyDelegationCriteria.active();
        proxyDelegationCriteria.wardId();
        proxyDelegationCriteria.delegatorId();
        proxyDelegationCriteria.delegateeId();
        proxyDelegationCriteria.distinct();
    }

    private static Condition<ProxyDelegationCriteria> criteriaFiltersAre(Function<Object, Boolean> condition) {
        return new Condition<>(
            criteria ->
                condition.apply(criteria.getId()) &&
                condition.apply(criteria.getScope()) &&
                condition.apply(criteria.getCategory()) &&
                condition.apply(criteria.getDelegatedDate()) &&
                condition.apply(criteria.getExpiryDate()) &&
                condition.apply(criteria.getActive()) &&
                condition.apply(criteria.getWardId()) &&
                condition.apply(criteria.getDelegatorId()) &&
                condition.apply(criteria.getDelegateeId()) &&
                condition.apply(criteria.getDistinct()),
            "every filter matches"
        );
    }

    private static Condition<ProxyDelegationCriteria> copyFiltersAre(
        ProxyDelegationCriteria copy,
        BiFunction<Object, Object, Boolean> condition
    ) {
        return new Condition<>(
            criteria ->
                condition.apply(criteria.getId(), copy.getId()) &&
                condition.apply(criteria.getScope(), copy.getScope()) &&
                condition.apply(criteria.getCategory(), copy.getCategory()) &&
                condition.apply(criteria.getDelegatedDate(), copy.getDelegatedDate()) &&
                condition.apply(criteria.getExpiryDate(), copy.getExpiryDate()) &&
                condition.apply(criteria.getActive(), copy.getActive()) &&
                condition.apply(criteria.getWardId(), copy.getWardId()) &&
                condition.apply(criteria.getDelegatorId(), copy.getDelegatorId()) &&
                condition.apply(criteria.getDelegateeId(), copy.getDelegateeId()) &&
                condition.apply(criteria.getDistinct(), copy.getDistinct()),
            "every filter matches"
        );
    }
}
