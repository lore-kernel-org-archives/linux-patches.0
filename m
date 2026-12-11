Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.96.220.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979687;
	b=KkTaJL8LcTUw8P/AadmNyTQCLUSiMlM2Sxn/H7T9+cR140ewJeniOgdjV5Jk2vqKu2Tk
	 rwd1MSuDUphPTyTWGwZlM5alZYeyso+QlKKRX+Iv9f3Bafpb7GMs+Vs8EtbSm4lHu8cPk
	 z5c9lHGQlnUyndkR4smmYjgdiPMhoxxoeErjlDrxCAi97KbRbNo+95a8YbU1dRpnctBJ2
	 I7xGjzun9W9SgpFrqIomYbXhLYbXpVWEqpt3hnH4EWizYAGbMBHFvI7X81PDlftw/SkNE
	 xnkxzY5Sa5pOf8AGDbcXalbwDgOGg2XYqjumwXYe6lbWSQoxBtjRPXeQyoFtAq2heow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979687;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:DKIM-Filter:
	 DKIM-Signature:Received:Date:From:To:CC:Subject:Message-ID:Reply-To:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 Precedence:Priority:Organization:X-ClientProxiedBy;
	bh=EbZV1lHbwutcDrsAkjbKmWydBgrWxmM7h8L5Vzz25ro=;
	b=A1AtPAYLY6Jg/PK29hJotjmp+FrgN6Uu9oHPFlJlcjMiuSiRtx0IDOIyGb1KF+DvC9ss
	 EcX42jktZLd0mfGm0NM7oORfYBhTwn3meZAAsztFpaqtscEDppiOr6JcNr8h8OO8r8qKp
	 eXA/iIE66Eb1btb/ElMxBT7AtFzCAv6/YoVMA/k+5PA4E/gZS0ArnErQvwITERxy6KYQT
	 oeTLQLvju+BKu5ofkDsNNUh4eX+mscXiYBbH/EaHV0oVXpK63nFYXQ7DJzua1EkgTx37T
	 L7yTmS06zDZ3RJWzO4IyCjNi/9n8smhmUI0ZAM+gcLpDFQtoWdCxo4WPqmrd8EHCxmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=secunet.com;
	spf=pass smtp.mailfrom=secunet.com;
	dkim=pass header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b=LTLHAMUB;
	arc=none smtp.remote-ip=62.96.220.36
Received: from mx1.secunet.com (mx1.secunet.com [62.96.220.36])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A139606A681
	for <patches@lists.linux.dev>; Fri, 11 Dec 2026 09:01:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A139606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=secunet.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=secunet.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b=LTLHAMUB
Received: from localhost (localhost [127.0.0.1])
	by mx1.secunet.com (Postfix) with ESMTP id 468AC207FB;
	Fri, 11 Dec 2026 10:01:24 +0100 (CET)
X-Virus-Scanned: by secunet
Received: from mx1.secunet.com ([127.0.0.1])
 by localhost (mx1.secunet.com [127.0.0.1]) (amavisd-new, port 10024)
 with ESMTP id 4sdH05sfa2Jm; Fri, 11 Dec 2026 10:01:23 +0100 (CET)
Received: from EXCH-02.secunet.de (rl2.secunet.de [10.32.0.232])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by mx1.secunet.com (Postfix) with ESMTPS id 453BD2080B;
	Fri, 11 Dec 2026 10:01:23 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 mx1.secunet.com 453BD2080B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=secunet.com;
	s=202301; t=1796979683;
	bh=EbZV1lHbwutcDrsAkjbKmWydBgrWxmM7h8L5Vzz25ro=;
	h=Date:From:To:CC:Subject:Reply-To:References:In-Reply-To:From;
	b=LTLHAMUBt7834qF2gRRc1UUfcQ1YkzWbxoGABoaxENpKV4xd93stHbe3iRi6FOCvg
	 5YHrw8XiqvVx/Sq1AiBJXRmhK4qbcFil0zGViPHTpreltIwF5sj88mSeRhh3Krq3Xo
	 14vNY04ErlqGACkDnKVLvmIiM1HAXwQdgVUtgFX6lBalFtwQo8xrWzbNHD4UVbv2gG
	 dl7ECHY7sv+byMkSR/Jnaco8Z5Vec7cFZK+mFZEPDpgpy0UrMSmAdePiGJ0elfnYer
	 5MRiPoBsAs7qIv7UcT70n5fba5qp3aSGk/BoxXN3pjJcZTPe8zKWnI2TDet6xNShut
	 4rf+5MZTaX7rg==
Received: from moon.secunet.de (172.18.149.1) by EXCH-02.secunet.de
 (10.32.0.172) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.49; Fri, 11 Dec
 2026 10:01:22 +0100
Date: Fri, 11 Dec 2026 10:01:20 +0100
From: Antony Antony <antony.antony@secunet.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
CC: <stable@vger.kernel.org>, <patches@lists.linux.dev>, Antony Antony
	<antony.antony@secunet.com>, Steffen Klassert <steffen.klassert@secunet.com>,
	Sasha Levin <sashal@kernel.org>
Subject: Re: [PATCH 6.18 318/588] xfrm: state: exact mark/mask match for
 SPI-keyed control-plane SA lookups
Message-ID: <axu74EnbSCdsUZY3@moon.secunet.de>
Reply-To: <antony.antony@secunet.com>
References: <20261210134031.977578958@linuxfoundation.org>
 <20261210134040.184262837@linuxfoundation.org>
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
In-Reply-To: <20261210134040.184262837@linuxfoundation.org>
Precedence: first-class
Priority: normal
Organization: secunet
X-ClientProxiedBy: EXCH-01.secunet.de (10.32.0.171) To EXCH-02.secunet.de
 (10.32.0.172)

On Thu, Dec 10, 2026 at 14:36:30 +0100, Greg Kroah-Hartman wrote:
> 6.18-stable review patch.  If anyone has any objections, please let me know.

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
> [ sashal: Dropped the xfrm_do_migrate_state() hunk since this tree has no MIGRATE_STATE code, and converted only the four existing lookup callers to the exact lookup. ]
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---
>  include/net/xfrm.h    |  3 +++
>  net/xfrm/xfrm_state.c | 56 +++++++++++++++++++++++++++++++++++--------
>  net/xfrm/xfrm_user.c  | 23 +++++++++---------
>  3 files changed, 61 insertions(+), 21 deletions(-)
> 
> diff --git a/include/net/xfrm.h b/include/net/xfrm.h
> index 8fde258d1eb24..d7fda8a8d6997 100644
> --- a/include/net/xfrm.h
> +++ b/include/net/xfrm.h
> @@ -1751,6 +1751,9 @@ struct xfrm_state *xfrm_state_lookup_byaddr(struct net *net, u32 mark,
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
> index 0e80906227dda..5e812b1a50ff5 100644
> --- a/net/xfrm/xfrm_state.c
> +++ b/net/xfrm/xfrm_state.c
> @@ -1203,11 +1203,19 @@ static struct xfrm_state *__xfrm_state_lookup_all(const struct xfrm_hash_state_p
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
> +		return x->mark.v == mark && x->mark.m == mask;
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
> @@ -1219,7 +1227,7 @@ static struct xfrm_state *__xfrm_state_lookup(const struct xfrm_hash_state_ptrs
>  		    !xfrm_addr_equal(&x->id.daddr, daddr, family))
>  			continue;
>  
> -		if ((mark & x->mark.m) != x->mark.v)
> +		if (!xfrm_state_mark_matches(x, mark, mask, exact))
>  			continue;
>  		if (!xfrm_state_hold_rcu(x))
>  			continue;
> @@ -1229,6 +1237,17 @@ static struct xfrm_state *__xfrm_state_lookup(const struct xfrm_hash_state_ptrs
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
> @@ -1259,7 +1278,7 @@ struct xfrm_state *xfrm_input_state_lookup(struct net *net, u32 mark,
>  
>  	xfrm_hash_ptrs_get(net, &state_ptrs);
>  
> -	x = __xfrm_state_lookup(&state_ptrs, mark, daddr, spi, proto, family);
> +	x = __xfrm_state_lookup(&state_ptrs, mark, 0, false, daddr, spi, proto, family);
>  	if (x) {
>  		spin_lock(&net->xfrm.xfrm_state_lock);
>  		if (x->km.state != XFRM_STATE_VALID) {
> @@ -1309,7 +1328,7 @@ static struct xfrm_state *__xfrm_state_lookup_byaddr(const struct xfrm_hash_stat
>  	return NULL;
>  }
>  
> -static inline struct xfrm_state *
> +static struct xfrm_state *
>  __xfrm_state_locate(struct xfrm_state *x, int use_spi, int family)
>  {
>  	struct xfrm_hash_state_ptrs state_ptrs;
> @@ -1319,7 +1338,7 @@ __xfrm_state_locate(struct xfrm_state *x, int use_spi, int family)
>  	xfrm_hash_ptrs_get(net, &state_ptrs);
>  
>  	if (use_spi)
> -		return __xfrm_state_lookup(&state_ptrs, mark, &x->id.daddr,
> +		return __xfrm_state_lookup(&state_ptrs, mark, 0, false, &x->id.daddr,
>  					   x->id.spi, x->id.proto, family);
>  	else
>  		return __xfrm_state_lookup_byaddr(&state_ptrs, mark,
> @@ -2371,7 +2390,7 @@ xfrm_state_lookup(struct net *net, u32 mark, const xfrm_address_t *daddr, __be32
>  	rcu_read_lock();
>  	xfrm_hash_ptrs_get(net, &state_ptrs);
>  
> -	x = __xfrm_state_lookup(&state_ptrs, mark, daddr, spi, proto, family);
> +	x = __xfrm_state_lookup(&state_ptrs, mark, 0, false, daddr, spi, proto, family);
>  	rcu_read_unlock();
>  	return x;
>  }
> @@ -2395,6 +2414,23 @@ xfrm_state_lookup_byaddr(struct net *net, u32 mark,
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
> index 2646ac6e7a1db..d923df2c6679f 100644
> --- a/net/xfrm/xfrm_user.c
> +++ b/net/xfrm/xfrm_user.c
> @@ -1070,11 +1070,12 @@ static struct xfrm_state *xfrm_user_state_lookup(struct net *net,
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
> @@ -1085,7 +1086,7 @@ static struct xfrm_state *xfrm_user_state_lookup(struct net *net,
>  		}
>  
>  		err = -ESRCH;
> -		x = xfrm_state_lookup_byaddr(net, mark,
> +		x = xfrm_state_lookup_byaddr(net, m.v & m.m,
>  					     &p->daddr, saddr,
>  					     p->proto, p->family);
>  	}
> @@ -2751,14 +2752,13 @@ static int xfrm_get_ae(struct sk_buff *skb, struct nlmsghdr *nlh,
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
> @@ -2799,7 +2799,6 @@ static int xfrm_new_ae(struct sk_buff *skb, struct nlmsghdr *nlh,
>  	struct xfrm_state *x;
>  	struct km_event c;
>  	int err = -EINVAL;
> -	u32 mark = 0;
>  	struct xfrm_mark m;
>  	struct xfrm_aevent_id *p = nlmsg_data(nlh);
>  	struct nlattr *rp = attrs[XFRMA_REPLAY_VAL];
> @@ -2819,9 +2818,10 @@ static int xfrm_new_ae(struct sk_buff *skb, struct nlmsghdr *nlh,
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
> @@ -2955,9 +2955,10 @@ static int xfrm_add_sa_expire(struct sk_buff *skb, struct nlmsghdr *nlh,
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
