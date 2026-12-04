Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385618;
	b=ZOYs42pZLabSFcvp39JmWD4MRHk1eBWXwmTOlHufnKZN3gmv1KCERMVSmozySYuwAbfr
	 fN6Y56C0ITRrYVUzgAxs9IDzw212JzwgPBJNsmkndFUwAPP6jhEkLOE/5ZkfOP/wdFz50
	 PEc5q/eiJ6xMynMq7ugQtNhwF3jjJ6yf7lMKEuAd/B2M+latzgAIG+8synq4jYulIOdP8
	 Of385rOuo0a2db1AYXpKYhAFF67rHppks+On05fH3W2+rI10o2vDPazo7kKLh6rRdSBu0
	 LSau/n25OU5BcDATmkiH4vtNVs78DBVKvPRh+dSE83zgwfp+TK265WfpaXJVu237aQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385618;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sJA/562Mw9KuvCBvZOLbRw9dOs6p8UWlqMMPjw2BB7w=;
	b=xMQF7vrVDGoHHy3EdJwWgsfadikrNTNj8TjdGZcaAYnN7VV7NARrJ/AX5226T1w6/AYR
	 06/wJAdYpijzZSIyrDnZolyLLKLddCHQHK8+DsusyCYpvA2cgIB/O7owOJrBKuAo5rNqC
	 P4GUVzdgZqOTolOHSlADjLFt6vdxw+BaCRRuEfi6i82cbhkjnf0Yd4beiKucPFc/sN0VL
	 whGg7Gt8PX4VcGE5wiKXssVr0Bm5FwwKhcpHtSrCnHawvku+RmW16V4Y5lsm5LOP7ykZ6
	 C/TyOXZt9M+kWzKu9v6UpYBlbF5y/yBV3l+RkvTxTStYDKzT2Litm6sGNM+AfptKe4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MNTdVeJg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76254606A335;
	Fri,  4 Dec 2026 12:00:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MNTdVeJg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E42961F000C2;
	Fri,  4 Dec 2026 12:00:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385618;
	bh=sJA/562Mw9KuvCBvZOLbRw9dOs6p8UWlqMMPjw2BB7w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MNTdVeJgdPmXa9ocmng1x0scVmumo/zIjfzYLjyeeqs1akJr6Zycod4IK2SkudIFW
	 9asu3tOsy47cp3LRaTcqplWljIORgAvPi1Wn1nJMdS80sO2VMR9qpa1amlev3ZXyvM
	 /sRcjdNWp/dakMOWP8ALrABxh3uso8A8hh9Lh/6U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mikulas Patocka <mpatocka@redhat.com>
Subject: [PATCH 6.6 0621/1167] dm-thin: fix data corruption if discard races with regular I/O
Date: Fri,  4 Dec 2026 19:00:48 +0900
Message-ID: <20261204100718.243131204@linuxfoundation.org>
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

From: Mikulas Patocka <mpatocka@redhat.com>

commit 62ee9c09366cad69410330087d990e469dd92314 upstream.

In the function break_up_discard_bio, if a discard hits the same block as
regular I/O, it was intended to skip the discard for the affected range.
However, the skip code only advances "data_begin", it doesn't advance
"virt_begin". So, the data_begin and virt_begin variables become
unsynchronized.

process_prepared_discard_passdown_pt1 calculates "data_end =
m->data_block + (m->virt_end - m->virt_begin);" - if m->data_block is
incremented and m->virt_begin isn't, it will overshoot the intended
discard range.

Cc: stable@vger.kernel.org
Fixes: e2dd8aca2d76 ("dm bio prison v1: improve concurrent IO performance")
Signed-off-by: Mikulas Patocka <mpatocka@redhat.com>
Assisted-by: Claude:claude-opus-5
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/md/dm-thin.c |    1 +
 1 file changed, 1 insertion(+)

--- a/drivers/md/dm-thin.c
+++ b/drivers/md/dm-thin.c
@@ -1707,6 +1707,7 @@ static void break_up_discard_bio(struct
 			(void) build_key(tc->td, PHYSICAL, data_begin, data_begin + len, &data_key);
 			if (bio_detain(tc->pool, &data_key, NULL, &data_cell)) {
 				/* contention, we'll give up with this range */
+				virt_begin += len;
 				data_begin += len;
 				continue;
 			}


