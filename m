Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439780;
	b=sE9ld11j6+5h9901wLfvGLDNC7vZuHNnZWA+MojU+QIAvY0Ch7+4a1jV6fmCaGYW/C6L
	 jzo5I6Kp0x8XTtaoimJY2zHdYr4SM3pNG94aAPjtMztJzVefQwH8376DPpxm45UJQv5Cp
	 cAiZ8Svr/NNZyNs1BVGqSWbU7M3ef7z5mwxh8eV0MIb8x97JMHg8gE6fLB9x5yDRFt5Ne
	 MjVN8G0UZuRl3htB7kPmwRRpFbBuaQScup8He7k5/b/E5ZdhpB4cc45fiOwKOkHRSYfyG
	 uwb+cEhg6ZpkL47oU6RRWDcv1O7Bf16xXP9xkIOVhM79bOYZGJ2tDUXnWVNw3fp++dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439780;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PCYbnH2V7Yc0ixk/5VhTVelzpsB9LvUUiHWYzsazL0I=;
	b=zWuXLvN+mxuJWSQ3ktYcv8HQcDns/UnU5Z9eDGWgzXDe/LBMpg24VoPbylq5rcrLyW8O
	 dgRyGenfRNM0fF8B7AcfzqGvfiHcT8GAs0ypLEnVBFsajPTChyDpr0GrXJopm2lj6DRF9
	 Ev4Y8iR2YwN29mJ+cA7EslHVQaoCQNQR7LaHbC+u41ksa0BwS2dk6b/f/8QB5wJSy7CP1
	 rkTiQ6AayppZlwwmd2PDA1ZnoVzd/4abcAxvwmLrWZ1pnSjw1P8geSdUeU4kLEyHNCfGG
	 MLeXSwF0RKDRxX+4kmmKVfFX30y8qXNWM5rHKm8Vdd1UgYD1i0ETmJ7cELB1g5MsG5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RRnWUtmB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0AD5606A321;
	Wed, 16 Dec 2026 16:49:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RRnWUtmB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 401A61F00936;
	Wed, 16 Dec 2026 16:49:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439779;
	bh=PCYbnH2V7Yc0ixk/5VhTVelzpsB9LvUUiHWYzsazL0I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RRnWUtmBmoQv7H/9CbD051cF2ztN87wnvxEM9U8iDvM04qWejigN3vrr2X30Aky2x
	 8JoZWcYM74avW5dZQQTVOAB61oPcxWOg19bb8e+RVEqQByuR46NIO4HKV47VeynsHL
	 mBhm4o8S1HztUWj7PSGe8KDCb32fcNL4W+WM9kBA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jaeyeong Lee <lee@jaeyeong.cc>,
	Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH 6.18 818/986] wifi: cfg80211: initialize BSS nodes after failed rehash
Date: Wed, 16 Dec 2026 15:51:17 +0100
Message-ID: <20261216145348.528431186@linuxfoundation.org>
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

From: Jaeyeong Lee <lee@jaeyeong.cc>

commit d27d35947de7e2fd5e05f2d6ff69f95f3b333115 upstream.

cfg80211_rehash_bss() removes the BSS from the rbtree before trying to
insert it under its new key. If insertion fails because another BSS has
the same key, the function removes the BSS from bss_list with
list_del().

The list node is then poisoned rather than initialized. As a result,
cfg80211_unlink_bss() does not recognize the BSS as already unpublished
and calls __cfg80211_unlink_bss(), which deletes the poisoned list node
and the already removed rbtree node again. This can corrupt both
containers and crash the kernel.

Clear the rbtree node immediately after erasing it, and use
list_del_init() on the failure path, so later unlink attempts recognize
that the BSS is no longer published.

Fixes: 7f12e26a194d ("wifi: cfg80211: make hash table duplicates more survivable")
Cc: stable@vger.kernel.org
Signed-off-by: Jaeyeong Lee <lee@jaeyeong.cc>
Link: https://patch.msgid.link/20261118135524.301519-1-lee@jaeyeong.cc
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/wireless/scan.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/net/wireless/scan.c
+++ b/net/wireless/scan.c
@@ -1757,8 +1757,9 @@ static void cfg80211_rehash_bss(struct c
 	lockdep_assert_held(&rdev->bss_lock);
 
 	rb_erase(&bss->rbn, &rdev->bss_tree);
+	RB_CLEAR_NODE(&bss->rbn);
 	if (!rb_insert_bss(rdev, bss)) {
-		list_del(&bss->list);
+		list_del_init(&bss->list);
 		if (!list_empty(&bss->hidden_list))
 			list_del_init(&bss->hidden_list);
 		if (!list_empty(&bss->pub.nontrans_list))


