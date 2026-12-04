Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388365;
	b=cahsm3nyvZFizwrHxQx8Rtl1Y6jK08EipxlHZgIUhRftTNXLhK+xUmVde1kHkDT55t5A
	 GgNoPr8q3WruyN7l8rm2R/PvV806ux192UrXi/1rsOOluHvAhR205yqRgA+uikdjxj0B3
	 PHXK58Bt0QfKOXLEVhbt/LlpBSTsNyK7TG/GNDLHZoxo91nwouwuvEHTfzTSQ58Cz9CUK
	 feKbjZtZrdKrao9Ebm3xdHcj24J+tHnU4DTrDRrf5V+POvoSouAop1eobf1ivYc9lkgVF
	 xlIia5jhvy/mO0Gu0NIF6RZER+2TbOzWSJvh+3vS5exI1wEM1YqI/AHc/blBRdZALzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388365;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=M0LlTMdx0purIEJ4r92UuomiuMgO/7OkKw7bdxcZHO0=;
	b=arYdFBJ+fadnPcAzLPYF5Tk5rt4pqgWMD9nGh4ROtev9Wj9llXQWAR5CXvwtcddaENBs
	 S+rlUBepVFXLhzFLMRVGqFDOtQ8Jhlq3BuwW31igDuX/PKcqczma/toDyzcDKrBcgnhiF
	 OYfY65Q5ice3hShJw09j27MTE9r+vYqFbiRkwWEq32XGqxsVHcohueFGILOoup1Ih8BKL
	 KT1BHTU+JkVNEqNLxwAJ9whUaVMDtojXmCu9Avb/4/fWOE0FjLWuoug/SLnazTXuo4SKz
	 /t4bDrkTlT6TuGVMfSH0TSTw7rzw3mf917TXdNTmMAYvpH1emhimFNnkIFB8A2Uu82Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UaydRCYR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48133606A322;
	Fri,  4 Dec 2026 12:46:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UaydRCYR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 766891F000C2;
	Fri,  4 Dec 2026 12:46:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388364;
	bh=M0LlTMdx0purIEJ4r92UuomiuMgO/7OkKw7bdxcZHO0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UaydRCYRMHAu+1RVexSEbWzEKiab4QhSmqr4MiQYoLTRNqBNxSlyDDqwycspRoL8c
	 740AEBgtlbSaYrxL0xe1TiL16EFvNSw9MFVW1/PEtFfm8N4xjfVkbcZ8+x+JBAE4kR
	 H0wucu3IXf2NtfevcQaiZYJGT47nzaHrTA3uGaJc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Wahid Khan <wahidzk0091@gmail.com>,
	Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH 6.1 0545/1059] wifi: cfg80211: dont truncate the merged MBSSID profile length
Date: Fri,  4 Dec 2026 19:01:16 +0900
Message-ID: <20261204100658.314881750@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
@@ -2307,7 +2307,7 @@ static void cfg80211_parse_mbssid_data(s
 		if (elem->data[0] < 1 || (int)elem->data[0] > 8)
 			continue;
 		for_each_element(sub, elem->data + 1, elem->datalen - 1) {
-			u8 profile_len;
+			size_t profile_len;
 
 			if (sub->id != 0 || sub->datalen < 4) {
 				/* not a valid BSS profile */


