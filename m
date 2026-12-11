Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951757;
	b=EXKfg2KHV5xlJnZBd7BKwk4l9oEeu1uB7UCk4mRvZK3/pmUaBXQ/13AhP1td2jN1cAhh
	 A2oogubU/dngRQJnnsm2udM2Q+hyaeDOE7WOtnoRgI5VG8L4ECmFBpVikKRilzzpdf4hU
	 qhlGaQK3ihLAmyZfIUcq2luYJB75QepQr1CLGWFNpxMEpi0IXdYvc/We6i4OZ+20F3Udf
	 bH11Bp/UP7ew5w6zmj1NYktpH4Uj+MTZY/hOyWyNPVfBbJPL9ebM+KI6cVCAASgJ9rYep
	 yhNURIgguFTu/LpNPBdX8TYB5L02haRIdr98dqyhAP9LOk8qMBII5jE73GJ7zoXSB4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951757;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:CC:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=G8noSyPEKNhD4xGVZvUK0D6PRgj2NB6O2v+6bL0F8Bw=;
	b=MoG0rVXK6yKEpbIOIhB2sTpHjpN9pM7cXKEAuo5DdylsF2aVrEyFQUf+SY3P2cHM8qPr
	 HoD5XIneoVnJ+G5oWrmQ1GdILhIXuiks2gECVGcHS7/kjQd6rse5Mh76mmWheq7isuJVW
	 fO4NB4ZOLuXUIUaqDhn299cQEwySnQNRnzk5CHS3uGv8NYXHeJ7mwcKYCGhO/j/ZUCneq
	 LC9Fhn3FYZIw+V6SZxMs33xeedhDcbs3nQTqempRyKmiBJj7Ika3QHOd2B9vG83Besc21
	 4M+sadvhRazW9A0TxGJFBltmgJAKZr2umo7pVIiAQ0sCDkyqYdu72e6ZSlD3961c+QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=l+LwNbF8;
	arc=none smtp.remote-ip=113.46.200.227
Received: from canpmsgout12.his.huawei.com (canpmsgout12.his.huawei.com [113.46.200.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9375606A31A
	for <patches@lists.linux.dev>; Fri, 11 Dec 2026 01:15:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9375606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=l+LwNbF8
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=G8noSyPEKNhD4xGVZvUK0D6PRgj2NB6O2v+6bL0F8Bw=;
	b=l+LwNbF8NR5qvcUVknUXsUHXGCDWBBKKYGiNhO5uiqosZBvRZ8hpukTmgbKZLm5ciIaKdK4HA
	xmhRRT2YhKV3V6PesjUxRLh3cgdD/9AoKS/v80vzO9kNxhVIYnLklp+nNeTPsjxj0SuygkuiQ9Q
	eUKsWVvL9cMlimjYT9mYUv8=
Received: from mail.maildlp.com (unknown [172.19.163.214])
	by canpmsgout12.his.huawei.com (SkyGuard) with ESMTPS id 4jls7X1tFbznTy3;
	Fri, 11 Dec 2026 09:15:04 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 337074057C;
	Fri, 11 Dec 2026 09:15:44 +0800 (CST)
Received: from [10.67.110.68] (10.67.110.68) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 11 Dec
 2026 09:15:43 +0800
Message-ID: <317f39c3-05e4-4daa-9747-c778b6390f6b@huawei.com>
Date: Fri, 11 Dec 2026 09:15:42 +0800
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 1/8] arm_mpam: resctrl: Add a helper to find the
 component counting an event
To: Reinette Chatre <reinette.chatre@intel.com>, <ben.horgan@arm.com>,
	<james.morse@arm.com>, <Dave.Martin@arm.com>, <fenghuay@nvidia.com>
CC: <tony.luck@intel.com>, <yu.c.chen@intel.com>, <babu.moger@amd.com>,
	<fustini@kernel.org>, <tan.shaopeng@jp.fujitsu.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<patches@lists.linux.dev>
References: <cover.1796932700.git.reinette.chatre@intel.com>
 <434ef098b8127c21fe0efebca0bf1821a7a75b06.1796932700.git.reinette.chatre@intel.com>
From: Jinjie Ruan <ruanjinjie@huawei.com>
In-Reply-To: <434ef098b8127c21fe0efebca0bf1821a7a75b06.1796932700.git.reinette.chatre@intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 kwepemk200008.china.huawei.com (7.202.194.74)



在 2026/12/11 4:11, Reinette Chatre 写道:
> resctrl_arch_rmid_read(), resctrl_arch_cntr_read() and
> resctrl_arch_reset_cntr() each find the component counting an event by
> converting the resctrl monitoring domain, or its header, to the MPAM
> domain that contains it and indexing that domain's per-event components.
> 
> Each copy depends on how the MPAM domain embeds the resctrl monitoring
> domain, so all three have to be kept in sync by hand when that structure
> changes.
> 
> Add find_mon_comp() to do this lookup in one place and use it in all
> three. Leave the checks of which events each function accepts in the
> callers since they differ: resctrl_arch_rmid_read() only reads cache
> occupancy, while resctrl_arch_cntr_read() and resctrl_arch_reset_cntr()
> only handle bandwidth.
> 
> No functional change intended.
> 
> Suggested-by: Jinjie Ruan <ruanjinjie@huawei.com>
> Suggested-by: Ben Horgan <ben.horgan@arm.com>
> Signed-off-by: Reinette Chatre <reinette.chatre@intel.com>
> ---
> Changes since v3:
> - Add Ben's Suggested-by tag.
> - Replace find_mbwu_mon_comp() with find_mon_comp(), which only does the
>   lookup and so can also be used by resctrl_arch_rmid_read(). (Ben)
> - Rework changelog.
> 
> Changes since RFC v2:
> - New patch.
> ---
>  drivers/resctrl/mpam_resctrl.c | 22 +++++++++++++---------
>  1 file changed, 13 insertions(+), 9 deletions(-)
> 
> diff --git a/drivers/resctrl/mpam_resctrl.c b/drivers/resctrl/mpam_resctrl.c
> index 5468367776e2..242dc1552b89 100644
> --- a/drivers/resctrl/mpam_resctrl.c
> +++ b/drivers/resctrl/mpam_resctrl.c
> @@ -510,12 +510,21 @@ static int read_mon_cdp_safe(struct mpam_resctrl_mon *mon, struct mpam_component
>  			  CDP_NONE, closid, rmid, val);
>  }
>  
> +static struct mpam_component *find_mon_comp(struct rdt_domain_hdr *hdr,
> +					    enum resctrl_event_id eventid)
> +{
> +	struct mpam_resctrl_dom *l3_dom;
> +
> +	l3_dom = container_of(hdr, struct mpam_resctrl_dom, resctrl_mon_dom.hdr);
> +
> +	return l3_dom->mon_comp[eventid];
> +}

This is more clear.

Reviewed-by: Jinjie Ruan <ruanjinjie@huawei.com>

> +
>  /* MBWU when not in ABMC mode (not supported), and CSU counters. */
>  int resctrl_arch_rmid_read(struct rdt_resource *r, struct rdt_domain_hdr *hdr,
>  			   u32 closid, u32 rmid, enum resctrl_event_id eventid,
>  			   void *arch_priv, u64 *val, void *arch_mon_ctx)
>  {
> -	struct mpam_resctrl_dom *l3_dom;
>  	struct mpam_component *mon_comp;
>  	u32 mon_idx = *(u32 *)arch_mon_ctx;
>  	enum mpam_device_features mon_type;
> @@ -529,8 +538,7 @@ int resctrl_arch_rmid_read(struct rdt_resource *r, struct rdt_domain_hdr *hdr,
>  	if (eventid >= QOS_NUM_EVENTS || !mon->class)
>  		return -EINVAL;
>  
> -	l3_dom = container_of(hdr, struct mpam_resctrl_dom, resctrl_mon_dom.hdr);
> -	mon_comp = l3_dom->mon_comp[eventid];
> +	mon_comp = find_mon_comp(hdr, eventid);
>  
>  	if (eventid != QOS_L3_OCCUP_EVENT_ID)
>  		return -EINVAL;
> @@ -547,7 +555,6 @@ int resctrl_arch_cntr_read(struct rdt_resource *r, struct rdt_l3_mon_domain *d,
>  			   enum resctrl_event_id eventid, u64 *val)
>  {
>  	struct mpam_resctrl_mon *mon = &mpam_resctrl_counters[eventid];
> -	struct mpam_resctrl_dom *l3_dom;
>  	struct mpam_component *mon_comp;
>  
>  	if (!mpam_is_enabled())
> @@ -556,8 +563,7 @@ int resctrl_arch_cntr_read(struct rdt_resource *r, struct rdt_l3_mon_domain *d,
>  	if (eventid == QOS_L3_OCCUP_EVENT_ID || !mon->class)
>  		return -EINVAL;
>  
> -	l3_dom = container_of(d, struct mpam_resctrl_dom, resctrl_mon_dom);
> -	mon_comp = l3_dom->mon_comp[eventid];
> +	mon_comp = find_mon_comp(&d->hdr, eventid);
>  
>  	return read_mon_cdp_safe(mon, mon_comp, mpam_feat_msmon_mbwu,
>  				 USE_PRE_ALLOCATED, closid, rmid, val);
> @@ -604,7 +610,6 @@ void resctrl_arch_reset_cntr(struct rdt_resource *r, struct rdt_l3_mon_domain *d
>  			     enum resctrl_event_id eventid)
>  {
>  	struct mpam_resctrl_mon *mon = &mpam_resctrl_counters[eventid];
> -	struct mpam_resctrl_dom *l3_dom;
>  	struct mpam_component *mon_comp;
>  
>  	if (!mpam_is_enabled())
> @@ -613,8 +618,7 @@ void resctrl_arch_reset_cntr(struct rdt_resource *r, struct rdt_l3_mon_domain *d
>  	if (eventid == QOS_L3_OCCUP_EVENT_ID || !mon->class)
>  		return;
>  
> -	l3_dom = container_of(d, struct mpam_resctrl_dom, resctrl_mon_dom);
> -	mon_comp = l3_dom->mon_comp[eventid];
> +	mon_comp = find_mon_comp(&d->hdr, eventid);
>  
>  	reset_mon_cdp_safe(mon, mon_comp, USE_PRE_ALLOCATED, closid, rmid);
>  }

