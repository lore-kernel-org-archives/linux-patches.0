Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.96.220.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979675;
	b=2uEpBI+319ihSZkHvMdqcCwl3wbAVndneJ+oOc4ttIh1g4TNtITRBgaRkNbFPxiB4wbo
	 3NbPy2xtb/2pJHjuJtPcCmByVdMRFv/dzixUjXeluWJ9R+tzhQ0dGfKN4j8kDjToFMmNQ
	 NtRQtRqCtC5A8B8lNs/Cy8F45hsc/9B+94wQZesLg7LdqCVRbBbzRSccXNW/z0CY7aMCx
	 dcIDFRZVFYJ+uFBWufoYK3uT0CUx7YobnJYXeKbglZVsCodE5ftTSimttZSJgMT+CX1I3
	 RLyyW7ZrTcdiuMeDZJ4BJYNz2toMSnDkeKI2qHCEt5HE0vCEVHgUuzBxeVfbv9yx+Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979675;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:DKIM-Filter:
	 DKIM-Signature:Received:Date:From:To:CC:Subject:Message-ID:Reply-To:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 Precedence:Priority:Organization:X-ClientProxiedBy;
	bh=HV0F6VujVYK0sHoinZLfSEUbobfZgN0ZAWyz8tB3wX0=;
	b=X4tUACaTJT6JkBscgS2sHbpdANDurE4u4owlbA4H16RgXVLrAQ6vHCi/C3l9o9hDbNn0
	 dW2zF6SRdc081qYPdhr9auMZv1aadFSWuHHoyX+9fsLhjRs8PErT/e/VkoNg5tWWMw74M
	 1qs7uLgi858fyTg8VUouGb/uJz3Z9aCCPSOE5DkFVsZ7gFOlSiSi1CRoyCLWV1BiPftXh
	 Uwh4G08Y5+A7HqZ2ZDNYbP2ql+kAxJ4SuMknuwPdaLwl4ZOQnKgyHClDZCWotpJHy9Wnj
	 pbt50S6Fr/VJFfzWHg48VuXf8Y195ffGrngko0ZfJpUwr6EEBsrO2p30Wssbt7+WNzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=secunet.com;
	spf=pass smtp.mailfrom=secunet.com;
	dkim=pass header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b=zYYhhTIu;
	arc=none smtp.remote-ip=62.96.220.36
Received: from mx1.secunet.com (mx1.secunet.com [62.96.220.36])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAEE4606A682
	for <patches@lists.linux.dev>; Fri, 11 Dec 2026 09:01:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAEE4606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=secunet.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=secunet.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b=zYYhhTIu
Received: from localhost (localhost [127.0.0.1])
	by mx1.secunet.com (Postfix) with ESMTP id CA5B7207FB;
	Fri, 11 Dec 2026 10:01:07 +0100 (CET)
X-Virus-Scanned: by secunet
Received: from mx1.secunet.com ([127.0.0.1])
 by localhost (mx1.secunet.com [127.0.0.1]) (amavisd-new, port 10024)
 with ESMTP id GvskT0YuZk7Z; Fri, 11 Dec 2026 10:01:06 +0100 (CET)
Received: from EXCH-02.secunet.de (rl2.secunet.de [10.32.0.232])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by mx1.secunet.com (Postfix) with ESMTPS id 868C3205CF;
	Fri, 11 Dec 2026 10:01:05 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 mx1.secunet.com 868C3205CF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=secunet.com;
	s=202301; t=1796979665;
	bh=HV0F6VujVYK0sHoinZLfSEUbobfZgN0ZAWyz8tB3wX0=;
	h=Date:From:To:CC:Subject:Reply-To:References:In-Reply-To:From;
	b=zYYhhTIuxUcnKhkef6/3q8o08UMfTp3S0k3MtvWfnLrlCGJU7rSdPax1RWifF/H0A
	 iIyxTuT7Bxgj6Kntk1qwHXGgzD8dVHNQXKj5oL/P9mBdx8xWEL9D+xZoWvqTOqk3uk
	 7RsP8VDiG4eBDOKtWwy6fhvZFnTOtS8O/qTarbHYAEo0eDZ2NqS+qbrUQmr73EcLvu
	 XRtOmEUzeiq6EjJWf4HoNWBQ7MTHNi7rvETFvQePwFxIvJf/0Kir+BwbWMBboBiKlV
	 LlXHV93c77hFQKX14RJdnNW9OqNj7+MXXIeK5EWoyZpA3/MTi59UAF+0AjHunCBYTG
	 aYU0OYAU1ytAA==
Received: from moon.secunet.de (172.18.149.1) by EXCH-02.secunet.de
 (10.32.0.172) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.49; Fri, 11 Dec
 2026 10:01:05 +0100
Date: Fri, 11 Dec 2026 10:01:02 +0100
From: Antony Antony <antony.antony@secunet.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
CC: <stable@vger.kernel.org>, <patches@lists.linux.dev>, Antony Antony
	<antony.antony@secunet.com>, Steffen Klassert <steffen.klassert@secunet.com>,
	Sasha Levin <sashal@kernel.org>
Subject: Re: [PATCH 6.12 318/592] xfrm: state: exact mark/mask match for
 SPI-keyed control-plane SA lookups
Message-ID: <axu7znovE438UY-e@moon.secunet.de>
Reply-To: <antony.antony@secunet.com>
References: <20261210134032.263532301@linuxfoundation.org>
 <20261210134040.485241822@linuxfoundation.org>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <20261210134040.485241822@linuxfoundation.org>
Precedence: first-class
Priority: normal
Organization: secunet
X-ClientProxiedBy: EXCH-01.secunet.de (10.32.0.171) To EXCH-02.secunet.de
 (10.32.0.172)

On Thu, Dec 10, 2026 at 14:36:29 +0100, Greg Kroah-Hartman wrote:
> 6.12-stable review patch.  If anyone has any objections, please let me know.

It is better not to backport it to anything older than 7.2, becasue the
users may see it as behaviour change without and related patches

a9d155ea9b44 ("xfrm: add XFRM_MSG_MIGRATE_STATE for single SA migration")

Please drop it. 

-antony
> 
> ------------------
> 
> From: Antony Antony <antony.antony@secunet.com>
> 
> [ Upstream commit 6362f459bfc485d805f0439ae4566c1b014abfa4 ]
> 
> Add __xfrm_state_lookup_exact(); wire it into DELSA/GETSA, GETAE/NEWAE,
> EXPIRE, MIGRATE_STATE.  xfrm_state_update() (UPDSA) keeps wildcard match
> because ALLOCSPI's larval state may be unmarked (mark 0/0), so an
> exact-match UPDSA would not find it and the ADD fallback would then
> fail with -EEXIST via xfrm_state_add().
> 
> Fixes: 3d6acfa7641f ("xfrm: SA lookups with mark")
> Signed-off-by: Antony Antony <antony.antony@secunet.com>
> Signed-off-by: Steffen Klassert <steffen.klassert@secunet.com>
> [ sashal: Replaced upstream's strict mark value equality with a masked comparison to match this tree's insert-time sanitizing, and dropped the xfrm_do_migrate_state() hunk since that feature is absent. ]
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---
>  include/net/xfrm.h    |  3 +++
>  net/xfrm/xfrm_state.c | 56 +++++++++++++++++++++++++++++++++++--------
>  net/xfrm/xfrm_user.c  | 23 +++++++++---------
>  3 files changed, 61 insertions(+), 21 deletions(-)
> 
> diff --git a/include/net/xfrm.h b/include/net/xfrm.h
> index b3d43c0772f5b..bf58efb87d584 100644
> --- a/include/net/xfrm.h
> +++ b/include/net/xfrm.h
> @@ -1669,6 +1669,9 @@ struct xfrm_state *xfrm_state_lookup_byaddr(struct net *net, u32 mark,
>  					    const xfrm_address_t *saddr,
>  					    u8 proto,
>  					    unsigned short family);
> +struct xfrm_state *xfrm_state_lookup_exact(struct net *net, const struct xfrm_mark *mark,
> +					   const xfrm_address_t *daddr, __be32 spi,
> +					   u8 proto, unsigned short family);
>  #ifdef CONFIG_XFRM_SUB_POLICY
>  void xfrm_tmpl_sort(struct xfrm_tmpl **dst, struct xfrm_tmpl **src, int n,
>  		    unsigned short family);
> diff --git a/net/xfrm/xfrm_state.c b/net/xfrm/xfrm_state.c
> index 0d726727d880b..efdf12f4e35e7 100644
> --- a/net/xfrm/xfrm_state.c
> +++ b/net/xfrm/xfrm_state.c
> @@ -1115,11 +1115,19 @@ static struct xfrm_state *__xfrm_state_lookup_all(const struct xfrm_hash_state_p
>  	return NULL;
>  }
>  
> -static struct xfrm_state *__xfrm_state_lookup(const struct xfrm_hash_state_ptrs *state_ptrs,
> -					      u32 mark,
> -					      const xfrm_address_t *daddr,
> -					      __be32 spi, u8 proto,
> -					      unsigned short family)
> +static bool xfrm_state_mark_matches(const struct xfrm_state *x, u32 mark, u32 mask, bool exact)
> +{
> +	if (exact)
> +		return x->mark.m == mask && (x->mark.v & mask) == (mark & mask);
> +	return (mark & x->mark.m) == x->mark.v;
> +}
> +
> +static struct xfrm_state *
> +__xfrm_state_lookup(const struct xfrm_hash_state_ptrs *state_ptrs,
> +		    u32 mark, u32 mask, bool exact,
> +		    const xfrm_address_t *daddr,
> +		    __be32 spi, u8 proto,
> +		    unsigned short family)
>  {
>  	unsigned int h = __xfrm_spi_hash(daddr, spi, proto, family, state_ptrs->hmask);
>  	struct xfrm_state *x;
> @@ -1131,7 +1139,7 @@ static struct xfrm_state *__xfrm_state_lookup(const struct xfrm_hash_state_ptrs
>  		    !xfrm_addr_equal(&x->id.daddr, daddr, family))
>  			continue;
>  
> -		if ((mark & x->mark.m) != x->mark.v)
> +		if (!xfrm_state_mark_matches(x, mark, mask, exact))
>  			continue;
>  		if (!xfrm_state_hold_rcu(x))
>  			continue;
> @@ -1141,6 +1149,17 @@ static struct xfrm_state *__xfrm_state_lookup(const struct xfrm_hash_state_ptrs
>  	return NULL;
>  }
>  
> +static struct xfrm_state *
> +__xfrm_state_lookup_exact(const struct xfrm_hash_state_ptrs *state_ptrs,
> +			  const struct xfrm_mark *mark,
> +			  const xfrm_address_t *daddr,
> +			  __be32 spi, u8 proto,
> +			  unsigned short family)
> +{
> +	return __xfrm_state_lookup(state_ptrs, mark->v, mark->m, true,
> +				   daddr, spi, proto, family);
> +}
> +
>  struct xfrm_state *xfrm_input_state_lookup(struct net *net, u32 mark,
>  					   const xfrm_address_t *daddr,
>  					   __be32 spi, u8 proto,
> @@ -1171,7 +1190,7 @@ struct xfrm_state *xfrm_input_state_lookup(struct net *net, u32 mark,
>  
>  	xfrm_hash_ptrs_get(net, &state_ptrs);
>  
> -	x = __xfrm_state_lookup(&state_ptrs, mark, daddr, spi, proto, family);
> +	x = __xfrm_state_lookup(&state_ptrs, mark, 0, false, daddr, spi, proto, family);
>  	if (x) {
>  		spin_lock(&net->xfrm.xfrm_state_lock);
>  		if (x->km.state != XFRM_STATE_VALID) {
> @@ -1221,7 +1240,7 @@ static struct xfrm_state *__xfrm_state_lookup_byaddr(const struct xfrm_hash_stat
>  	return NULL;
>  }
>  
> -static inline struct xfrm_state *
> +static struct xfrm_state *
>  __xfrm_state_locate(struct xfrm_state *x, int use_spi, int family)
>  {
>  	struct xfrm_hash_state_ptrs state_ptrs;
> @@ -1231,7 +1250,7 @@ __xfrm_state_locate(struct xfrm_state *x, int use_spi, int family)
>  	xfrm_hash_ptrs_get(net, &state_ptrs);
>  
>  	if (use_spi)
> -		return __xfrm_state_lookup(&state_ptrs, mark, &x->id.daddr,
> +		return __xfrm_state_lookup(&state_ptrs, mark, 0, false, &x->id.daddr,
>  					   x->id.spi, x->id.proto, family);
>  	else
>  		return __xfrm_state_lookup_byaddr(&state_ptrs, mark,
> @@ -2254,7 +2273,7 @@ xfrm_state_lookup(struct net *net, u32 mark, const xfrm_address_t *daddr, __be32
>  	rcu_read_lock();
>  	xfrm_hash_ptrs_get(net, &state_ptrs);
>  
> -	x = __xfrm_state_lookup(&state_ptrs, mark, daddr, spi, proto, family);
> +	x = __xfrm_state_lookup(&state_ptrs, mark, 0, false, daddr, spi, proto, family);
>  	rcu_read_unlock();
>  	return x;
>  }
> @@ -2278,6 +2297,23 @@ xfrm_state_lookup_byaddr(struct net *net, u32 mark,
>  }
>  EXPORT_SYMBOL(xfrm_state_lookup_byaddr);
>  
> +struct xfrm_state *
> +xfrm_state_lookup_exact(struct net *net, const struct xfrm_mark *mark,
> +			const xfrm_address_t *daddr, __be32 spi,
> +			u8 proto, unsigned short family)
> +{
> +	struct xfrm_hash_state_ptrs state_ptrs;
> +	struct xfrm_state *x;
> +
> +	rcu_read_lock();
> +	xfrm_hash_ptrs_get(net, &state_ptrs);
> +
> +	x = __xfrm_state_lookup_exact(&state_ptrs, mark, daddr, spi, proto, family);
> +	rcu_read_unlock();
> +	return x;
> +}
> +EXPORT_SYMBOL(xfrm_state_lookup_exact);
> +
>  struct xfrm_state *
>  xfrm_find_acq(struct net *net, const struct xfrm_mark *mark, u8 mode, u32 reqid,
>  	      u32 if_id, u32 pcpu_num, u8 proto, const xfrm_address_t *daddr,
> diff --git a/net/xfrm/xfrm_user.c b/net/xfrm/xfrm_user.c
> index 51859f94ab7dd..646a65b8958b5 100644
> --- a/net/xfrm/xfrm_user.c
> +++ b/net/xfrm/xfrm_user.c
> @@ -1009,11 +1009,12 @@ static struct xfrm_state *xfrm_user_state_lookup(struct net *net,
>  	struct xfrm_state *x = NULL;
>  	struct xfrm_mark m;
>  	int err;
> -	u32 mark = xfrm_mark_get(attrs, &m);
> +
> +	xfrm_mark_get(attrs, &m);
>  
>  	if (xfrm_id_proto_match(p->proto, IPSEC_PROTO_ANY)) {
>  		err = -ESRCH;
> -		x = xfrm_state_lookup(net, mark, &p->daddr, p->spi, p->proto, p->family);
> +		x = xfrm_state_lookup_exact(net, &m, &p->daddr, p->spi, p->proto, p->family);
>  	} else {
>  		xfrm_address_t *saddr = NULL;
>  
> @@ -1024,7 +1025,7 @@ static struct xfrm_state *xfrm_user_state_lookup(struct net *net,
>  		}
>  
>  		err = -ESRCH;
> -		x = xfrm_state_lookup_byaddr(net, mark,
> +		x = xfrm_state_lookup_byaddr(net, m.v & m.m,
>  					     &p->daddr, saddr,
>  					     p->proto, p->family);
>  	}
> @@ -2685,14 +2686,13 @@ static int xfrm_get_ae(struct sk_buff *skb, struct nlmsghdr *nlh,
>  	struct sk_buff *r_skb;
>  	int err;
>  	struct km_event c;
> -	u32 mark;
>  	struct xfrm_mark m;
>  	struct xfrm_aevent_id *p = nlmsg_data(nlh);
>  	struct xfrm_usersa_id *id = &p->sa_id;
>  
> -	mark = xfrm_mark_get(attrs, &m);
> +	xfrm_mark_get(attrs, &m);
>  
> -	x = xfrm_state_lookup(net, mark, &id->daddr, id->spi, id->proto, id->family);
> +	x = xfrm_state_lookup_exact(net, &m, &id->daddr, id->spi, id->proto, id->family);
>  	if (x == NULL)
>  		return -ESRCH;
>  
> @@ -2733,7 +2733,6 @@ static int xfrm_new_ae(struct sk_buff *skb, struct nlmsghdr *nlh,
>  	struct xfrm_state *x;
>  	struct km_event c;
>  	int err = -EINVAL;
> -	u32 mark = 0;
>  	struct xfrm_mark m;
>  	struct xfrm_aevent_id *p = nlmsg_data(nlh);
>  	struct nlattr *rp = attrs[XFRMA_REPLAY_VAL];
> @@ -2753,9 +2752,10 @@ static int xfrm_new_ae(struct sk_buff *skb, struct nlmsghdr *nlh,
>  		return err;
>  	}
>  
> -	mark = xfrm_mark_get(attrs, &m);
> +	xfrm_mark_get(attrs, &m);
>  
> -	x = xfrm_state_lookup(net, mark, &p->sa_id.daddr, p->sa_id.spi, p->sa_id.proto, p->sa_id.family);
> +	x = xfrm_state_lookup_exact(net, &m, &p->sa_id.daddr, p->sa_id.spi,
> +				    p->sa_id.proto, p->sa_id.family);
>  	if (x == NULL)
>  		return -ESRCH;
>  
> @@ -2889,9 +2889,10 @@ static int xfrm_add_sa_expire(struct sk_buff *skb, struct nlmsghdr *nlh,
>  	struct xfrm_user_expire *ue = nlmsg_data(nlh);
>  	struct xfrm_usersa_info *p = &ue->state;
>  	struct xfrm_mark m;
> -	u32 mark = xfrm_mark_get(attrs, &m);
>  
> -	x = xfrm_state_lookup(net, mark, &p->id.daddr, p->id.spi, p->id.proto, p->family);
> +	xfrm_mark_get(attrs, &m);
> +
> +	x = xfrm_state_lookup_exact(net, &m, &p->id.daddr, p->id.spi, p->id.proto, p->family);
>  
>  	err = -ENOENT;
>  	if (x == NULL)
> -- 
> 2.53.0
> 
> 
> 
