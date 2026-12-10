Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915140;
	b=F8m1u2FDguCxv9NUCeL2pwHGVSM4t25QAT2IzO4Lsgmb0CqeasEID3q7Lvb1rVOyeHhq
	 hkbVPPPGxLB3pxrYloymkIxlITluSmPG9G2F9eNvKlc/pV6ZVQuGtgYeCnMwzxIwm0fux
	 0dxzHFoLWIhaw5WMMZLMQUJKG9J+A7B5nkE+y7B2Z5v7fPm6RwpAXVRxQrSpKiwmWKIq0
	 6fdWdtrrEotI5XW2c38zUfx3dzIAqYzZg2D61N50kyT4GuK+W7tlktFNgei0uOOkp8wpl
	 xD2hZXOmDHNRgaxgghhqu2EfJH4a4ddtGAR1KTMdcu0PR/hAkAq49Eam9s9q/cb1wwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915140;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ga9rfXkycOKP/ut5pfHhsgO20lurGL4TqOTThXvIlLg=;
	b=N791LF1i2iZJVXoLdl0L0Y/dS+rIUuya7MKPm5je9sy9I/Rbxievrd2tXHWnrIEIhFyI
	 NhyqmTQZgQxvIrEonDCotgDaQHllQiaZBBrS21nFBgx47xuYOBRd39FuEgV6JCu8c7Lc4
	 ujSo1HnzpyuUHJteiatX/+6VWT1VpXrTO6GsngEs0DSn30g1Rgk8W8RhN3fLeFrXILEqu
	 Gv5ex0rVBlu40c3xfvc1U2EHor/ihFVT2k6f+ER/x/nA+n6BFQrM0anJoEtdapwy0DjOz
	 6eD2hxwOxDayDFHAjS2iymaWW0etNjITYiBLGlFXeMPlSp3I29Ne2CzXfPhI9kwgcpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dJGbmF+V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC048606A31A;
	Thu, 10 Dec 2026 15:05:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dJGbmF+V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5A421F00936;
	Thu, 10 Dec 2026 15:05:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915140;
	bh=ga9rfXkycOKP/ut5pfHhsgO20lurGL4TqOTThXvIlLg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dJGbmF+VcpiL25trdDWKP0tA/AIhTG/2kj897ymCc54zCAGanOJzAY7q/F3VtvzG7
	 jH/2IJNgS1ns4QcJGSQCvOhqvE5rViOBkQKn8v621ycnqwfl6Wg0eDuMh3iOo4ymgl
	 trMJ7ufvLaAbY21Ih1p4sIcEGCm4u/ULFb+26obA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tony Luck <tony.luck@intel.com>,
	"Borislav Petkov (AMD)" <bp@alien8.de>,
	stable@kernel.org,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 478/592] x86/resctrl: Add SNC support for Granite Rapids "D" CPU
Date: Thu, 10 Dec 2026 14:39:09 +0100
Message-ID: <20261210134044.381855796@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
[ sashal: Placed the entry after Crestmont because the Darkmont entry is absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/x86/kernel/cpu/resctrl/monitor.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/x86/kernel/cpu/resctrl/monitor.c b/arch/x86/kernel/cpu/resctrl/monitor.c
index b4dcfe6d0831a..b1ff54f56973e 100644
--- a/arch/x86/kernel/cpu/resctrl/monitor.c
+++ b/arch/x86/kernel/cpu/resctrl/monitor.c
@@ -1145,6 +1145,7 @@ static const struct x86_cpu_id snc_cpu_ids[] __initconst = {
 	X86_MATCH_VFM(INTEL_EMERALDRAPIDS_X, 0),
 	X86_MATCH_VFM(INTEL_GRANITERAPIDS_X, 0),
 	X86_MATCH_VFM(INTEL_ATOM_CRESTMONT_X, 0),
+	X86_MATCH_VFM(INTEL_GRANITERAPIDS_D, 0),
 	{}
 };
 
-- 
2.53.0



