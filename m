Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385494;
	b=NCp5r27erXl+GBeLhN+kaTN30ObozEdIDDP6MCoI7/YibU9Oal1iG5P6v4g2fMbzRU5a
	 kdXIbK1w6sR/G3dHECdsxg8Xe/EosjEUat2J1hg0vO3eWOHDBpFZ/pvXKJmLU0hROCOmu
	 ml5C6JmglWr0GQwRdlrpWmA49us5W6yTkvKSYlApf2gvGsIPDbNe1SV5DXeA/Am8s9wld
	 Ck7BfsyA1jAnOfCuME0/3SkT6gusBhcQuNMFEcY6FuxjAhULt/FWh68uxaiL+02+Jwfs/
	 I3xZeYL0Bf9qzdJUXH7HSgb+wfb6lGTPkjovhEZmqxC+uBjqi9EOHIJdKSU25nRC/GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385494;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=C6s40FCbsJj9mbu+MLtZ/0hrIGqmGW8BDeUWSbujBKE=;
	b=INNmjG6hvNYIOp71FmAYyVVfmHtTjAceirHpO5pj+P9HCyzkGbDDj0vXGObMnwhpHjPN
	 fh46bk3KNrmOf7/K6pf+6xoua89zyVJ2tbJEkwAgznB9BC54qMi0Lj42dM4A6JShEdOsj
	 J5ROCi6xaBVudWyRTTTfWcmaYS8QAPIi3G9zp5hnOFwPRvDt7ASF4Zd51RdODpQQSlADX
	 3s5Fq1X1Zpp0b9px7WX3TNHEX7yuU4v/oiKa4a6j+YMNndslHgnWRCS8it1nY4mqTTlW+
	 nYnKBKlyfAiK2PL9JfLPoXrNUu6u4YEKZB8CkBSS263Qol86rkaWs1rdlA+9Ii1idiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Pj8Hf83W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 384DA606A332;
	Fri,  4 Dec 2026 11:58:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Pj8Hf83W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82C4D1F00897;
	Fri,  4 Dec 2026 11:58:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385494;
	bh=C6s40FCbsJj9mbu+MLtZ/0hrIGqmGW8BDeUWSbujBKE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Pj8Hf83WjMKkiGlilr5PKbSSw6jAImYkrldm2xUWScsgOtBEIbZGavp9gTBCD64r+
	 wgY1uPvS414dDJDAkVk1rig0JWoAGi9eHrrclL2cFj/NlPDOvNav5PSWwyUW9Mv5pT
	 WNT1IXzkE/MO7ptlXZTZ5zKhjOAaxC2b2ANViL8Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhao Li <enderaoelyther@gmail.com>,
	Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH 6.6 0575/1167] wifi: cfg80211: release rejected nontransmitted BSS reference
Date: Fri,  4 Dec 2026 19:00:02 +0900
Message-ID: <20261204100717.030936955@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Zhao Li <enderaoelyther@gmail.com>

commit f3c45d5b741a7d7586e639c2f55d2557029f2e1a upstream.

Repeated MBSSID reports without an SSID can leak BSS entries outside the
scan cache, where the BSS entry limit cannot account for them.

__cfg80211_bss_update() returns a referenced BSS. If adding it to the
transmitting BSS list fails, unlinking drops the cache reference, but the
caller reference is lost when res is cleared.

Release the caller reference before discarding the unlinked BSS.

LLM assistance was used to find the bug and review.

Fixes: 0b7808818cb9 ("wifi: cfg80211: fix BSS refcounting bugs")
Cc: stable@vger.kernel.org
Signed-off-by: Zhao Li <enderaoelyther@gmail.com>
Link: https://patch.msgid.link/20261028141731.6185-1-enderaoelyther@gmail.com
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/wireless/scan.c |    1 +
 1 file changed, 1 insertion(+)

--- a/net/wireless/scan.c
+++ b/net/wireless/scan.c
@@ -2232,6 +2232,7 @@ cfg80211_inform_single_bss_data(struct w
 		if (cfg80211_add_nontrans_list(data->source_bss, &res->pub)) {
 			if (__cfg80211_unlink_bss(rdev, res)) {
 				rdev->bss_generation++;
+				bss_ref_put(rdev, res);
 				res = NULL;
 			}
 		}


