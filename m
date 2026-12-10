Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913280;
	b=tGoxT3D5MbKWayHkXZSiP9Ji+MiqglVa2aHp0nCyOpqmkJmG1IjGY3O8LmPw/nKN1E8z
	 PIHk43g6rcG4x/lbqDIXymUlhKrRozub8myJrlbmyPvpdcFYtOW7UOrLOnfiKr6WqPfNI
	 hp4TzKle2HioWH1gsTZJ9Ss2CyUncnUyTYurB15km9HaQ2BTjOUVQW5SsG2UlMXQ7TNZR
	 txLDyu8vrOjXp+BgCdS52W7ymk6SqNHYyrpfmnrWKrzbVFJmH4wDBL9solsfB4+jy3A3g
	 jXPtK1Sk4fX71U0clbeIHbvWhT/xxNY/1B4r0Gr8vh20jhxicK6AZOYkVvz+vXwTD2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913280;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XQa7KuLPOwDcqTLI1wBw+4jmW482UDhSLSKAWI762KA=;
	b=lMwz4q2F2yQLENj53YgR7WZW2HS9cWXVMNF1f4QR0tjZIPDcM2ycPfQao0M6FyR1tnwf
	 cxJDY0r6XiudHo4VJ285IcTXKXBwOFX6JeYPjB4RPeuPgRHYuvngfoQTqAocMA3hdKSiu
	 82WzExpzqCLEeSGn2sVt11tAv7Yh9myy7tUD/ogIFv3MoR0wq9wJ21ldr9SG+5UJj0X6S
	 4+FoMMZSrAtpHdPZzXAjWAKqQKXuefgzSDKAY9BVMLOrr/7HgniEQEHjMOExDPNzNtmys
	 HcdSTalotHGJ0Ubvlr5dUbX9XVSu8dRSxMtTyoFgIynGBUa/8ZOd2cDk7L/KFhbzupw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qsg+yuLD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77506606A329;
	Thu, 10 Dec 2026 14:34:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qsg+yuLD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65CB41F0092B;
	Thu, 10 Dec 2026 14:34:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913279;
	bh=XQa7KuLPOwDcqTLI1wBw+4jmW482UDhSLSKAWI762KA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qsg+yuLD02lfHTvQJnOIN8SCC5BVPkUIdoV96GNJzbZCw64NkPKsnBtRyi3cy/Nmz
	 pVgO+s/hnZV43KkGwpEIQeIfRDkHeN+rfHrIgsai1K23PE6QKIEbvfbKt+YdYaY8XW
	 2MbLpg1HwGOrXYx2erQoLWZkfSg1IxTHQ1yRnad4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tony Luck <tony.luck@intel.com>,
	"Borislav Petkov (AMD)" <bp@alien8.de>,
	stable@kernel.org,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 433/588] x86/resctrl: Add SNC support for Granite Rapids "D" CPU
Date: Thu, 10 Dec 2026 14:38:25 +0100
Message-ID: <20261210134042.948935654@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Tony Luck <tony.luck@intel.com>

[ Upstream commit 0833bc1d4ad71144500f6ca8601672580624f24f ]

Sub-NUMA Cluster (SNC) mode divides available RMID counters between
NUMA nodes that share an instance of an L3 cache.

Granite Rapids "D" CPUs can enable SNC mode, so Linux must adjust
when SNC is enabled.

Update the table of SNC capable CPU models.

Signed-off-by: Tony Luck <tony.luck@intel.com>
Signed-off-by: Borislav Petkov (AMD) <bp@alien8.de>
Cc: <stable@kernel.org>
Link: https://patch.msgid.link/20261119184524.12846-1-tony.luck@intel.com
[ sashal: Inserted the INTEL_GRANITERAPIDS_D entry after INTEL_ATOM_CRESTMONT_X because the INTEL_ATOM_DARKMONT_X context line is missing in this tree. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/x86/kernel/cpu/resctrl/monitor.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/x86/kernel/cpu/resctrl/monitor.c b/arch/x86/kernel/cpu/resctrl/monitor.c
index d16253607ac47..e9bd12382742f 100644
--- a/arch/x86/kernel/cpu/resctrl/monitor.c
+++ b/arch/x86/kernel/cpu/resctrl/monitor.c
@@ -367,6 +367,7 @@ static const struct x86_cpu_id snc_cpu_ids[] __initconst = {
 	X86_MATCH_VFM(INTEL_EMERALDRAPIDS_X, 0),
 	X86_MATCH_VFM(INTEL_GRANITERAPIDS_X, 0),
 	X86_MATCH_VFM(INTEL_ATOM_CRESTMONT_X, 0),
+	X86_MATCH_VFM(INTEL_GRANITERAPIDS_D, 0),
 	{}
 };
 
-- 
2.53.0



