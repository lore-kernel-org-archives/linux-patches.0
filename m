Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438142;
	b=cetZiZEYl6YAvTXXCRH1je/UC2koZhAPAkaxawNTT3zr8pBL7pUGVeJ9+V0ui3EBLxeP
	 et2bhMpYHD5SCu9vvlZBtjBLrRUEL/HsHTokOA6Vr2ml6u37oxoyVItOfXZt274P4+PVu
	 sgQNMEkTDF+apEnsBra0gd3orQTDHreId6+EWhsDRcIXDa+NJgrrUp7fP+Er2MtSsBukB
	 bG72Iyl7ER0XtocG/AZCO9JyKmJ77XyzXu5mzd/uluN0YizgygD+TbRq5Y3WEfrgQstOU
	 yMd73z/ww0A0NsN4r6k9E+ZiFS6whbTMj/9JmcTw2l6Bfx3TEP85ajxDJiwpc4qkpUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438142;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eIis3X0hRH6k9L4ZE2Vwjj4iCqzM+5L0YaR6yGblKTg=;
	b=xVT/nkTjZtxeeO7oHPSP3R31YbRgWJuKvKsArZqpTTwgDSQXeUaHwRlY/mMDbSWG/1rB
	 0B+ishxpVpq3gjpztzSNr45H1jBKmH9YwaohsD3lpthUdWb8YoNouo6jGodn7InAn797+
	 Lez3aB9HroTYRel3GHL8zDkdA5iDtBSE7bbsBn1kEgNKQ61kBwGjgck1l15C2PgpuV7H8
	 iNFHcRiFLiHn/d1f/PIanBlypGfd97OZWVLJ/Dj6GDTabeLn1BwJBsiKZ6zTWJ1hFOaon
	 lvyOVbd0Aian5TGjNwkxqWjy6+5AQQmWNwMJ9RrsgbB4wAVqNYyEnpyjTbB0Yep1j0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Kz+7o/7y";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 111B9606A31D;
	Wed, 16 Dec 2026 16:22:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Kz+7o/7y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CB0B1F00936;
	Wed, 16 Dec 2026 16:22:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438141;
	bh=eIis3X0hRH6k9L4ZE2Vwjj4iCqzM+5L0YaR6yGblKTg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Kz+7o/7yJo59oOvXrqEPS9CvQVQkL8OReRTxDhOfhWBM4PaLv/ypEtSyM2KunAy5e
	 NP2Qx9myB/4yrO3z1W+3cY3+O6Z/KYKG0unQ2pG1RFD02+L4exNwY147Mq8I+NmoXF
	 4fnCqcl8CWesWVhMBqGsHeIHCgsfbYpRoteveJLs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mohammad Shahid <mdshahid03@gmail.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 238/986] powerpc/perf/vpa-dtl: use GFP_ATOMIC for DTL buffer allocation
Date: Wed, 16 Dec 2026 15:41:37 +0100
Message-ID: <20261216145335.131795337@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
User-Agent: quilt/0.69
X-stable: review
X-Patchwork-Hint: ignore
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Mohammad Shahid <mdshahid03@gmail.com>

[ Upstream commit 9500416c8aa7c271b85be6a0d5856da62b60223a ]

The DTL buffer is allocated while holding dtl_global_lock, which
is spinlock.

GFP_KERNEL allow direct memory reclaim and may sleep. Combining
GFP_KERNEL with GFP_ATOMIC does not remove the direct reclaim.

Use GFP_ATOMIC alone to ensure the allocation does not sleep
while the spinlock is held.

The issue is reported by script coccinelle call_kern.cocci.

Signed-off-by: Mohammad Shahid <mdshahid03@gmail.com>
Fixes: 4708fba19ade ("powerpc/vpa_dtl: Add interface to expose vpa dtl counters via perf")
Reviewed-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
Signed-off-by: Madhavan Srinivasan <maddy@linux.ibm.com>
Link: https://patch.msgid.link/20261102143719.165508-1-mdshahid03@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/powerpc/perf/vpa-dtl.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/powerpc/perf/vpa-dtl.c b/arch/powerpc/perf/vpa-dtl.c
index 3c1d1c28deb9a..ac8c94a9ef953 100644
--- a/arch/powerpc/perf/vpa-dtl.c
+++ b/arch/powerpc/perf/vpa-dtl.c
@@ -338,7 +338,7 @@ static int vpa_dtl_mem_alloc(int cpu)
 	if (!dtl_cache)
 		return -ENOMEM;
 
-	buf = kmem_cache_alloc_node(dtl_cache, GFP_KERNEL | GFP_ATOMIC, cpu_to_node(cpu));
+	buf = kmem_cache_alloc_node(dtl_cache, GFP_ATOMIC, cpu_to_node(cpu));
 	if (!buf) {
 		pr_warn("buffer allocation failed for cpu %d\n", cpu);
 		return -ENOMEM;
-- 
2.53.0



