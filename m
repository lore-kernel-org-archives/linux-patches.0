Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385500;
	b=TvnQy2E/DSZ8006IY/E2ZHvbPFJMANjmvg3XeTpWUQPgIF5bKSvSVxl4C9eihm8lKoO+
	 0twpzGCxToZQnBNz0yhUfuKqqW1oAfSqCFxXstSOXbhM0LaDqH3OwXIefr63o4zN7LwXv
	 e5aRnbJ9lhx5k74p4Sd28bWRX1MTnoswGII2KlPrO1xPvdhUtux3Hv27ILbfAj6GIfoiG
	 dTMo0RZTYf1KkKc0A4cZTqJCNI1H063EvAVp/uD3Ag/JEdkZ9G0JM0UZsOujSLYwoIPII
	 rmuecjXyLtM8c+ZOJfVKYSftUjgJ9WIqfzIX9eqcyxuShCCTWb/w781/zOr5TKMfyrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385500;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Bvou6mFvtt3MkIVG9OLLmxx0Qv7+M8kv0DR/gqQjXi4=;
	b=5qA3ueKt+K1oiXDxcBMtG/I/ZhG4uMK62p0rtDs48CGOl73iKuYO4L1mG0vASPLeE4ZH
	 imWuomOjwfVMqG54s7kS80XaByJk7rALdwQvekJ6bQ2AX3xesJfzyxGRDGZXhUZHCNM9n
	 ez0kEBn1yN485tB5x5hy3uiYv0nbl0AYZuJ3SNkoYUvEU5q+4g7cybM5WVqvCGO6x2PgK
	 f+Y+MnNGQg1tX98d+Uy25bB10GPcNipSL1i+gBvpOXcYwHryBuQ8H996/zG2tM961cHKA
	 rl2rajSMUyyBVO1FNtFFmV8NVHNZkknWq3Xt0c2Ie9LRkOvjj3de6pq0ivgQjz8I3/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UjhoyyNH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C6B3606A333;
	Fri,  4 Dec 2026 11:58:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UjhoyyNH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8BC491F00A09;
	Fri,  4 Dec 2026 11:58:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385500;
	bh=Bvou6mFvtt3MkIVG9OLLmxx0Qv7+M8kv0DR/gqQjXi4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UjhoyyNHejoLs2g5ZsV8k8Fz+kZKdLimKyUovqtzLM/PU1mvgQOwEsIE/3voTwcPk
	 8Os4vToEiIMGayLVyQTtyrRQ0zJyWSNWBaRdokDPejaJfiyp2MmMpCaYNNPqOcHx1+
	 Aw148cnU2kmt8YNNL9Q5cfSEch2HO4UytMLTtJdE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Wahid Khan <wahidzk0091@gmail.com>,
	Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH 6.6 0577/1167] wifi: cfg80211: dont truncate the merged MBSSID profile length
Date: Fri,  4 Dec 2026 19:00:04 +0900
Message-ID: <20261204100717.081759144@linuxfoundation.org>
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

From: Wahid Khan <wahidzk0091@gmail.com>

commit 3ea152f3f77eeffc37b2f4423688b4df9136f90c upstream.

cfg80211_parse_mbssid_data() keeps the length of a non-transmitted BSSID
profile in a u8. cfg80211_merge_profile() returns a size_t, and it
concatenates a profile that is split over several Multiple BSSID
elements, so the merged length can be well above 255 even though every
single sub-element is at most 255 bytes long.

The value is then cut to its low 8 bits. A 300 byte profile is handled
as a 44 byte one: the elements after the cut are lost from the generated
non-transmitted BSS, and if the Multiple BSSID-Index element lies past
the cut the BSS is dropped altogether. Any AP in range can send such a
profile.

The multi-link code further down in the same file already uses a signed
size type for the profile length. Do the same here, cfg80211_find_ie()
and cfg80211_gen_new_ie() take a size_t anyway.

Fixes: fe806e4992c9 ("cfg80211: support profile split between elements")
Cc: stable@vger.kernel.org
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
Link: https://patch.msgid.link/20261104211451.693451-1-wahidzk0091@gmail.com
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/wireless/scan.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/net/wireless/scan.c
+++ b/net/wireless/scan.c
@@ -2373,7 +2373,7 @@ cfg80211_parse_mbssid_data(struct wiphy
 		if (elem->data[0] < 1 || (int)elem->data[0] > 8)
 			continue;
 		for_each_element(sub, elem->data + 1, elem->datalen - 1) {
-			u8 profile_len;
+			size_t profile_len;
 
 			if (sub->id != 0 || sub->datalen < 4) {
 				/* not a valid BSS profile */


