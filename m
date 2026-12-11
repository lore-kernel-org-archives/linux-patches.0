Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.96.220.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979760;
	b=AXcV1AtrGGGQiH06sqkhxPOs95BLx9PdJaKMWY9f2fgKBz4dGSuLwo84tjYDD3AH0kTM
	 N930DIQDgYi07xyIhP2/sRdWjd1stadYng22Qg4wCL2hCg6QB0IFGGACaSXo27Z2McMKB
	 TtTSVvzFqn779+Zoo/WruNPcWHmw9NiaXcjhj1wuyI/C83C1ICm6F830JXAzszE+n1Ba+
	 RtTMzrXYFnSUza4VtP+Hah+fchkAZwoeddThXXdlKJuSX68PjtvA0JvhTjB2iHduaQ2JZ
	 GAbsnY1ZVD7ij6p/0C7zyOJkycCEljzgh2lxmLHmn955VvJ97DRH68Qqtv/XQMlmSkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979760;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:DKIM-Filter:
	 DKIM-Signature:Received:Date:From:To:CC:Subject:Message-ID:Reply-To:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 Precedence:Priority:Organization:X-ClientProxiedBy;
	bh=VZE656iL7V+DP51KmFkjaXj9qFZF2FDaUNG8o43K+Mw=;
	b=sFllnixleYvoErAIBELxudmJ9lsQe2RZfVjVWPMCofyqHXXpmckY5nk8K1lQhWqI/i1/
	 PKSuMqjzdpPWPE+nGS2U4op/QmiJF4F00QnB2Kd4SEczuBIg4xkYo4d9wKLrNL89H1afN
	 SM29ZKAmQqK+AnH/Oh4icdx8Uarjs5bCH2YVC5udDPUerSOeQvmiLMPXmIRO9wdC4PXxV
	 hGNZNxbA5hcWosMvIOa12J0f88Glm3g1HhmQNFrZcDnCI8gIJ4xm8hicb8NhHzHZbFLoH
	 7K5mgJt4njTrGa90bW8VNUxxmx+ZL7sm6FCtqpD4MDZz4Z0/5M5Qu2bqR+z4/AS3yMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=secunet.com;
	spf=pass smtp.mailfrom=secunet.com;
	dkim=pass header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b=CNZ4U2J1;
	arc=none smtp.remote-ip=62.96.220.36
Received: from mx1.secunet.com (mx1.secunet.com [62.96.220.36])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3542E606A684
	for <patches@lists.linux.dev>; Fri, 11 Dec 2026 09:02:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3542E606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=secunet.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=secunet.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b=CNZ4U2J1
Received: from localhost (localhost [127.0.0.1])
	by mx1.secunet.com (Postfix) with ESMTP id 6F0402085B;
	Fri, 11 Dec 2026 10:02:37 +0100 (CET)
X-Virus-Scanned: by secunet
Received: from mx1.secunet.com ([127.0.0.1])
 by localhost (mx1.secunet.com [127.0.0.1]) (amavisd-new, port 10024)
 with ESMTP id GbFHn-59IoWr; Fri, 11 Dec 2026 10:02:36 +0100 (CET)
Received: from EXCH-02.secunet.de (rl2.secunet.de [10.32.0.232])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by mx1.secunet.com (Postfix) with ESMTPS id 5635220799;
	Fri, 11 Dec 2026 10:02:36 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 mx1.secunet.com 5635220799
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=secunet.com;
	s=202301; t=1796979756;
	bh=VZE656iL7V+DP51KmFkjaXj9qFZF2FDaUNG8o43K+Mw=;
	h=Date:From:To:CC:Subject:Reply-To:References:In-Reply-To:From;
	b=CNZ4U2J1s2RW2IloL1QDdUc5vFMJjC9sfKdzBlZhY7KFCu4cKjNxX9OJ0NaPb1f0X
	 Ro0cnR5In30945qD24x0VkaMBLoOliUzee9E7JCsnWbCmW3UpbpmrRU0pLQIv5v2l5
	 4n8nWVAT7S3bDrephG4OgoTXgy+YpaJUUHBfFXz6nVozjhFGdOCRS2OwhweULC+Lev
	 sURkk1ns3MBDJUsur11oy5lQJxBnzTuzkfQ1Wo+2UhPMlPqtyFkGrC4BB8IbFj0To7
	 lmoODHxRBaDKOF5ldykYPxBQgTC6DTVlYcnHBF1dHUD1C61eS6wOnNJmcMcbF1lZiM
	 y16Y8o8fwF/Iw==
Received: from moon.secunet.de (172.18.149.1) by EXCH-02.secunet.de
 (10.32.0.172) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.49; Fri, 11 Dec
 2026 10:02:35 +0100
Date: Fri, 11 Dec 2026 10:02:33 +0100
From: Antony Antony <antony.antony@secunet.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
CC: <stable@vger.kernel.org>, <patches@lists.linux.dev>, Antony Antony
	<antony.antony@secunet.com>, Steffen Klassert <steffen.klassert@secunet.com>,
	Sasha Levin <sashal@kernel.org>
Subject: Re: [PATCH 6.1 330/443] xfrm: state: exact mark/mask match for
 SPI-keyed control-plane SA lookups
Message-ID: <axu8KT_08fcOlvw5@moon.secunet.de>
Reply-To: <antony.antony@secunet.com>
References: <20261210134019.829754986@linuxfoundation.org>
 <20261210134028.879720685@linuxfoundation.org>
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
In-Reply-To: <20261210134028.879720685@linuxfoundation.org>
Precedence: first-class
Priority: normal
Organization: secunet
X-ClientProxiedBy: EXCH-01.secunet.de (10.32.0.171) To EXCH-02.secunet.de
 (10.32.0.172)

On Thu, Dec 10, 2026 at 14:38:53 +0100, Greg Kroah-Hartman wrote:
> 6.1-stable review patch.  If anyone has any objections, please let me know.

It is better not to backport it to anything older than 7.2, becasue the
users may see it as behaviour change without and related patches:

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
> [ sashal: Adapted the direct SPI lookup in xfrm_state_find() to preserve wildcard matching, omitting changes for the absent input-cache lookup and MIGRATE_STATE handler. ]
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---
>  include/net/xfrm.h    |  3 +++
>  net/xfrm/xfrm_state.c | 58 +++++++++++++++++++++++++++++++++++--------
>  net/xfrm/xfrm_user.c  | 23 +++++++++--------
>  3 files changed, 62 insertions(+), 22 deletions(-)
> 
> diff --git a/include/net/xfrm.h b/include/net/xfrm.h
> index b189418cb9d05..bcd50b123bbfc 100644
> --- a/include/net/xfrm.h
> +++ b/include/net/xfrm.h
> @@ -1557,6 +1557,9 @@ struct xfrm_state *xfrm_state_lookup_byaddr(struct net *net, u32 mark,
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
> index 6b4fa60de6d89..c35b5a5cbd9fd 100644
> --- a/net/xfrm/xfrm_state.c
> +++ b/net/xfrm/xfrm_state.c
> @@ -975,11 +975,19 @@ static void xfrm_hash_ptrs_get(const struct net *net, struct xfrm_hash_state_ptr
>  	} while (read_seqcount_retry(&net->xfrm.xfrm_state_hash_generation, sequence));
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
> @@ -991,7 +999,7 @@ static struct xfrm_state *__xfrm_state_lookup(const struct xfrm_hash_state_ptrs
>  		    !xfrm_addr_equal(&x->id.daddr, daddr, family))
>  			continue;
>  
> -		if ((mark & x->mark.m) != x->mark.v)
> +		if (!xfrm_state_mark_matches(x, mark, mask, exact))
>  			continue;
>  		if (!xfrm_state_hold_rcu(x))
>  			continue;
> @@ -1001,6 +1009,17 @@ static struct xfrm_state *__xfrm_state_lookup(const struct xfrm_hash_state_ptrs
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
>  static struct xfrm_state *__xfrm_state_lookup_byaddr(const struct xfrm_hash_state_ptrs *state_ptrs,
>  						     u32 mark,
>  						     const xfrm_address_t *daddr,
> @@ -1027,7 +1046,7 @@ static struct xfrm_state *__xfrm_state_lookup_byaddr(const struct xfrm_hash_stat
>  	return NULL;
>  }
>  
> -static inline struct xfrm_state *
> +static struct xfrm_state *
>  __xfrm_state_locate(struct xfrm_state *x, int use_spi, int family)
>  {
>  	struct xfrm_hash_state_ptrs state_ptrs;
> @@ -1037,7 +1056,7 @@ __xfrm_state_locate(struct xfrm_state *x, int use_spi, int family)
>  	xfrm_hash_ptrs_get(net, &state_ptrs);
>  
>  	if (use_spi)
> -		return __xfrm_state_lookup(&state_ptrs, mark, &x->id.daddr,
> +		return __xfrm_state_lookup(&state_ptrs, mark, 0, false, &x->id.daddr,
>  					   x->id.spi, x->id.proto, family);
>  	else
>  		return __xfrm_state_lookup_byaddr(&state_ptrs, mark,
> @@ -1159,8 +1178,8 @@ xfrm_state_find(const xfrm_address_t *daddr, const xfrm_address_t *saddr,
>  	x = best;
>  	if (!x && !error && !acquire_in_progress) {
>  		if (tmpl->id.spi &&
> -		    (x0 = __xfrm_state_lookup(&state_ptrs, mark, daddr, tmpl->id.spi,
> -					      tmpl->id.proto, encap_family)) != NULL) {
> +		    (x0 = __xfrm_state_lookup(&state_ptrs, mark, 0, false, daddr,
> +					      tmpl->id.spi, tmpl->id.proto, encap_family)) != NULL) {
>  			to_put = x0;
>  			error = -EEXIST;
>  			goto out;
> @@ -1873,7 +1892,7 @@ xfrm_state_lookup(struct net *net, u32 mark, const xfrm_address_t *daddr, __be32
>  	rcu_read_lock();
>  	xfrm_hash_ptrs_get(net, &state_ptrs);
>  
> -	x = __xfrm_state_lookup(&state_ptrs, mark, daddr, spi, proto, family);
> +	x = __xfrm_state_lookup(&state_ptrs, mark, 0, false, daddr, spi, proto, family);
>  	rcu_read_unlock();
>  	return x;
>  }
> @@ -1897,6 +1916,23 @@ xfrm_state_lookup_byaddr(struct net *net, u32 mark,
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
>  	      u32 if_id, u8 proto, const xfrm_address_t *daddr,
> diff --git a/net/xfrm/xfrm_user.c b/net/xfrm/xfrm_user.c
> index 024ec9e6c94c1..507b4434693d9 100644
> --- a/net/xfrm/xfrm_user.c
> +++ b/net/xfrm/xfrm_user.c
> @@ -834,11 +834,12 @@ static struct xfrm_state *xfrm_user_state_lookup(struct net *net,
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
> @@ -849,7 +850,7 @@ static struct xfrm_state *xfrm_user_state_lookup(struct net *net,
>  		}
>  
>  		err = -ESRCH;
> -		x = xfrm_state_lookup_byaddr(net, mark,
> +		x = xfrm_state_lookup_byaddr(net, m.v & m.m,
>  					     &p->daddr, saddr,
>  					     p->proto, p->family);
>  	}
> @@ -2442,14 +2443,13 @@ static int xfrm_get_ae(struct sk_buff *skb, struct nlmsghdr *nlh,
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
> @@ -2490,7 +2490,6 @@ static int xfrm_new_ae(struct sk_buff *skb, struct nlmsghdr *nlh,
>  	struct xfrm_state *x;
>  	struct km_event c;
>  	int err = -EINVAL;
> -	u32 mark = 0;
>  	struct xfrm_mark m;
>  	struct xfrm_aevent_id *p = nlmsg_data(nlh);
>  	struct nlattr *rp = attrs[XFRMA_REPLAY_VAL];
> @@ -2506,9 +2505,10 @@ static int xfrm_new_ae(struct sk_buff *skb, struct nlmsghdr *nlh,
>  	if (!(nlh->nlmsg_flags&NLM_F_REPLACE))
>  		return err;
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
> @@ -2640,9 +2640,10 @@ static int xfrm_add_sa_expire(struct sk_buff *skb, struct nlmsghdr *nlh,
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
