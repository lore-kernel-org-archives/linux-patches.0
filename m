Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796409777;
	b=m0Lu4imVbcapveGUtys8ndOggNQnmu1CHCImPo0IsPQv393ztnj3W6XOxBL76vVGl9Gq
	 +MkezySdMy3URxIZtGRi5ew6kpXww4m9kHDCTM53WjLlNsPQnJ9EzWm8zLE/KzqhwJn5U
	 sfm87VlJBlSZiCvBEJwlf7BTPwrnHnWhlKu57qCDGFBRgxb+7/C+aL2G29Pyaj2CCBm0U
	 EaeKHBSD5Bxjma+SOZssZQ4qyBYxHapzDyBVbptNAef2kFj75RMOJbdDYNqoC/vXjCZIR
	 ajgn6pY0x14MN4bQVdm7IoROZappMOvn1xY1+tnJRrI7Br7k+glj0evqm1QbQVm2+vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409777;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=gCxaWDJkMpvx6a3JfLhKBlK3ePCGVUGyQhtx/0pLwgY=;
	b=2SMxP7MD9hNPGguc8Kdsdk1S4DJvnP27xRDjTju92RzrWRL++pIM98W6o+452cHcjOcg
	 D+iWhpHAKAm2Xu3ef9GIKnUpBeS/y2DiQQ4ben4axrldnjRIugU18cWxwXFqEBYUKGgZB
	 o4XK3pg7SYlDJC83oCweNg/kD4ChCbvi1HiCC3VF6X5DtUidHZXefxoFrB6jjsw4HjiWV
	 OEDEbUU0S2bTOpptjaCjauHRdg4drSQFSSV7KQZLXqVrg9kLm6nphYxxuYpvm2M6q9ek+
	 dws8KLMgUrGGt+Pjb9aS9qtNVOvH6xU7uDVUzlrsTUJD3EyeFRblItVfCqPYh4rn8lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=FoAz9SPN;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=c9+6YnRY;
	arc=none smtp.remote-ip=103.168.172.155
Received: from fhigh-a4-smtp.messagingengine.com (fhigh-a4-smtp.messagingengine.com [103.168.172.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C7C1606A322
	for <patches@lists.linux.dev>; Fri,  4 Dec 2026 18:42:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C7C1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=FoAz9SPN;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=c9+6YnRY
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.phl.internal (Postfix) with ESMTP id DA10114000DD
	for <patches@lists.linux.dev>; Fri,  4 Dec 2026 13:42:55 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-04.internal (MEProxy); Fri, 04 Dec 2026 13:42:55 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796409775;
	 x=1796496175; bh=gCxaWDJkMpvx6a3JfLhKBlK3ePCGVUGyQhtx/0pLwgY=; b=
	FoAz9SPNwj8Ql0qg6fCzOdnRMCcTW9nU8zAX6OtxjUVZp4dlcXHyvEarCBxG34yY
	/i6pU+NTCF1NJno8J6JuhNAKf8G7CHt7d3mLuVqrSuX55fT/XbPhw238JVepqMbA
	kzH4Kw+jUJtiG5szmyrH5gZlhjbLWxhyr6HHttmdRF6ktr+ozECrDTgmvjOjqx6Y
	9cuQoCHJ6VLWw2cmY8DvCKgO1RMiECTq+lhfHcaI25Q4D+LeGPt7UyWT+K4yeRIT
	BnaTBKwzBIInFs8LSVn6hM2MHKOml6Evc2I8VVpKUq3ZlIwpv5O5iWY4IXz4ex89
	lgMy/V3MZ/asRuyA/Qo8lw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796409775; x=
	1796496175; bh=gCxaWDJkMpvx6a3JfLhKBlK3ePCGVUGyQhtx/0pLwgY=; b=c
	9+6YnRYXhnoS6G4GgofeD486AmhYhO9XGO09Up32cDZGuucacwmARoP22TMZlLrm
	ftTjTZ0GZbM9SHHAl9PDxYcN+3WTrKCO3wS3rMR6ortcKkS4UF2Y+ZVfllfNxsge
	vYeRzeIUDJceUyoMmgnPSzarfyEuw67YCPeIcuBzTFT2xLnhp4jdpo5bLBw/lypc
	nfQosFESCMLyojWE6EKRsbzXjJE1YlikwjppC2ZPOSASYECpMwGQiLHbZ9hPKFS4
	BxeTta2M+oyV6fgw9OnJQdKts/FGQejz8wX+xFfAzoUbzZdZK8ZcZYy5T2Q9tw9d
	QiJgXRHBCMgIf88G6WZgg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796409775; d=pobox.com;
	mf=PGJhcnJ5bkBwb2JveC5jb20+;
	rt=PHBhdGNoZXNAbGlzdHMubGludXguZGV2Pg==;
	s=fm3:rsa-sha256:EBYgyfoO8sfFYig6ZAFAnxspnd56FaC5T/yVeJIRepBRQr/
	vX69KjlCc2I9o/q9H/+Je3bnnh7JaUqsE8xeQrGnFaWHfn9yV8aC68Ph/vx6wXoi
	MUrwn2CApjGZUtBT+ifXsn8A390kyJYV0RXn8B2U2Ct3XkeaWYzqs2t5/wNUiNLs
	WbawxI90I08ZmCa6KrpT7jwd3vnjuI42VP1A+NdO7oK3KrNqsWTVGXNc34/Ap7dF
	TRYTz8tj1YwEgbG9V4DQRM03asftQmCq8WuXlvQpGHpLWqaV6x5bhBqTMbMwA5OX
	VdYSyjt+xkgE9xXgkA/LMWzxsu7NW+BlizaBS0Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=14;
	hn=cc,content-language,content-transfer-encoding,content-type,
	date,feedback-id,from,in-reply-to,message-id,mime-version,
	references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:w703svsAshr44gd8AlFGb6rVBujlfBtZJcVK734rHfU=:pReioRnr3CPpttVG6+F11on2yiLuZ2LWZcUEsx0ovg0=;
X-ME-Sender: <xms:rwkTa6g596oz9hAwzQuvZ5d7IXqST3RigyyLAz4m7jBJ2WK-w2yoJw>
    <xme:rwkTa8m5nvK8V11bBkn9MfgoLhSwRB4xQ4e4BOPauo9iEXiufNrLR5GQPdCyY7JkZ
    LBB38NyGB6nDwVwt_0z4YyIgYD8DxIgHiboRx8QrPDoz4Ta4X7BhLBA>
X-ME-Received: <xmr:rwkTaxVHVsJm4efYFQjBMLzdRX4hBWO-y_Ov1dKMCdN9Ty87wvDFDQbJi7Uzh7hvNhqIxCo2gmgPZJZ8NT5oj6CZG4ux01p3>
X-ME-Proxy-Cause: dmFkZTFZ/iqJ23fngh/9SvLbfDcmY6KufmMuTzBl5VGpsUOrj58JN3cneNWOqb7CRAdQ/s
    kbZ+4s3eI/3o/YPh0uOpK8Er/KR7d+py8jL4zVBOOjZ7yvXg2b2D37E30kPDw6fJbQckj+
    mNYJOwGsCd5ZTGjOunjZja9TPcQT6j1+OJULVl2D3mkc6jtzgGAR6DI6xErfV09eJ9Vi0q
    PBPzt8uCSrQE/LDSe54qyQGhJv4UhNwa2NI3vr6KFK0Do8fuFiM+vsnMm6SY/EWzD1ICzA
    KfMD/p4Xgnl8DgUtj2UZebqrEbsiXlbWdm3IHGKVfmBlZTjKPSGTM8LR/3awOx+/ysH+Qy
    Nlq28vFz034UWtG51SCmZL9yAtrcFlzTYnRUt62kKRf/i6lR68PpWyyQbksdmsCgkRkOsq
    NjJ9/M98LvnkbOzbb8ZkHDT6kOGsb46gtGTk1S8cOVQLxPhmxbvSYaGzC+a94KosHPSItl
    oYi7LFcH63QzBOF9IoRthtY+ZkGyrWqRniHRVo6gfhgxuAKQ6rxMATFUzEAIqTVvp8yQJG
    kiNtK821MqGhuX1aoLCPtvg4WOKIzktI3E9jzwJfoTarlarzzSWj994an/Eeg5Rvu8KJXA
    punoT3CHh/PJzlPIsCa8O0eJIZwTCi7RhW3QX6F1hC0UcdsLujZ+PV61vpAg
X-ME-Proxy: <xmx:rwkTa5vz8yqf1lHVlQ2gb6UZ2YDsgy1ntF8Ux-CXQvRGJGVn-7_rpw>
    <xmx:rwkTa84IOT3xT5PgXlUtqlQ90QhuKXI0lzuBN1VT1zK6v_ZFeurkmQ>
    <xmx:rwkTa0RShGN_4-uEXHLaZBh0SS2eV8YlmTeXIPGWIoeTkBQnoor-Og>
    <xmx:rwkTa3tA4IxKmJKxLh6hMzpj1X3j1Y_-N7Q07WEEldUW5cOKwuwHPA>
    <xmx:rwkTa0CDwrhPVM_hGPs8MePK-H5iKb2Din3WOfgACancLEKMeet7T3pU>
Feedback-ID: i6289494f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 4 Dec 2026 13:42:53 -0500 (EST)
Message-ID: <4abc87c6-7ed4-4519-ae86-29e9b393b85a@pobox.com>
Date: Fri, 4 Dec 2026 10:42:52 -0800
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
Subject: Re: [PATCH 6.1 1663/2857] mm/hugetlb: fix mremap deadlock when PMD
 sharing is possible
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, Li Zhe <lizhe.67@bytedance.com>,
 "David Hildenbrand (Arm)" <david@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 Peter Xu <peterx@redhat.com>, Mike Rapoport <rppt@kernel.org>,
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>,
 Sasha Levin <sashal@kernel.org>
References: <20261118150201.293410965@linuxfoundation.org>
 <20261118150301.203755895@linuxfoundation.org>
Content-Language: en-US
From: "Barry K. Nathan" <barryn@pobox.com>
In-Reply-To: <20261118150301.203755895@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 11/18/26 6:44 AM, Greg Kroah-Hartman wrote:
> 6.1-stable review patch.  If anyone has any objections, please let me know.
> 
> ------------------
> 
> From: Li Zhe <lizhe.67@bytedance.com>
> 
> [ Upstream commit 92daa8652f88c8cfc05f4899a8408a04b02f211e ]
> 
> move_hugetlb_page_tables() holds the mapping's i_mmap_rwsem for
> write while moving hugetlb PTEs. This prevents races with truncation
> and protects huge_pmd_unshare(), but the move loop must not call
> helpers that can acquire the same rwsem for read.
> 
> huge_pte_alloc() can do that when the destination can use PMD
> sharing: it may call huge_pmd_share(), which takes i_mmap_rwsem for
> read while searching for a shareable PMD table. Calling it while the
> move path already holds i_mmap_rwsem for write can deadlock.
> 
> Avoid that path for PMD-sized hugetlb mappings that can use PMD
> sharing. Instead of allocating or sharing the destination page table
> while moving, zap the source range and let the destination fault path
> populate or share the PMD lazily.
> 
> Reuse the hugetlb unmap logic for the source-side zap by splitting
> the core loop out of __unmap_hugepage_range(). The wrapper keeps the
> existing tlb_start_vma(), tlb_end_vma() and huge_pmd_unshare_flush()
> behavior, while move_hugetlb_page_tables() can reuse the unmap loop
> with its existing mmu_gather.
> 
> Link: https://lore.kernel.org/20261022034543.51226-4-lizhe.67@bytedance.com
> Fixes: 550a7d60bd5e ("mm, hugepages: add mremap() support for hugepage backed vma")
> Signed-off-by: Li Zhe <lizhe.67@bytedance.com>
> Co-developed-by: David Hildenbrand (Arm) <david@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
> Cc: Muchun Song <muchun.song@linux.dev>
> Cc: Oscar Salvador <osalvador@suse.de>
> Cc: Peter Xu <peterx@redhat.com>
> Cc: Mike Rapoport <rppt@kernel.org>
> Cc: Jose A. Perez de Azpillaga <azpijr@gmail.com>
> Cc: <stable@vger.kernel.org>
> [ sashal: moved existing MMU notifier calls into the unmap wrapper to preserve notification ordering ]
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---
>   mm/hugetlb.c | 66 ++++++++++++++++++++++++++++++++++++++--------------
>   1 file changed, 48 insertions(+), 18 deletions(-)

I tried testing 6.1.y on arm64 for the first time since 2024 and I got
this compile error (with 6.1.194-rc1):

mm/hugetlb.c: In function ‘__unmap_hugepage_range’:
mm/hugetlb.c:5516:27: error: unused variable ‘mm’ [-Werror=unused-variable]
  5516 |         struct mm_struct *mm = vma->vm_mm;
       |                           ^~
cc1: all warnings being treated as errors

It turns out that 6.1.193 also fails to build but 6.1.192 is OK. I
bisected it and the culprit is the patch that I'm replying to now.

I dug into it a bit further and it happens when CONFIG_HUGETLBFS is
enabled but CONFIG_MMU_NOTIFIER is disabled. The following steps
create a minimal config that reproduces this build failure, on
both arm64 and i386:

make tinyconfig
./scripts/config -e CONFIG_WERROR
./scripts/config -e CONFIG_SYSFS
./scripts/config -e CONFIG_HUGETLBFS
make olddefconfig

This build failure appears specific to 6.1.y. It does not happen for
me on 6.6.164-rc1, 6.12.121-rc1, 6.18.67-rc1, 7.3.8-rc1, or 7.4-rc5.
-- 
-Barry K. Nathan  <barryn@pobox.com>
