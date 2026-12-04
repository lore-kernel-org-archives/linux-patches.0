Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386565;
	b=M64X7NPjOSIpFbJCKq1JkLm6qHKW4xn6CRGNUeQO22wV+pF3IEiQD0JNUwJVehIborda
	 D8CsU82C1CKAJ2Ipr139KaJaYezE9vtip2CFwT+VgQ4EdF4zSvpI0vYvvnp65IylVPLN9
	 zinssDe4vICcf8KLLvr8Tv1VoETNNQJkmZ6/4h9U2mX9vLbtbOLlPyNrOx/xIR8vm59Vc
	 JuAPPnc1xSQEQAO1x/wRyT4Ty1TTul4ZQYtNdDwO9TRQvSL73Dcd9Grj2LzqSz8LJrmF7
	 uhyowBDNtB0j1NeGZpz2ZfL/mf+NUVRHz1if98ToUyOXAMIH26oELCu8VhGVuaQ88sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386565;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UEbDr/gP9+P0A84fiqxS50/umUiyl3Wc6ZpNo9gMy7U=;
	b=Dz4jZE0qnUYVCg+2Vcx0vnqs6nDc0QWXR2GtP1ZHREZ56hoD+kprBOsZ5nzluM10Pirq
	 hTyAsSSuvQ4d4o8ne8iY65DgvaPQnXmutW6fp4fq71JQUi/NtE5nKcCvgM1jqv6uaiACa
	 aTVNOeLoIbB0z428P3iY+LQbuzLj3phW73WaJ1qNQALVfleE5s4YFP3K6HNtLJkrJTojS
	 p3WETw4V01+9uwg3Do61qoDw+c/VjtrGwtTT6jmLv22eKY3pI34dvuMgvs2wPRYtY0aK9
	 4grLRbVxVgHShrSomuk1BAPgLkIhgCtsDHqRP/o3aBgCn6MRFOw70GN283JWTteyoHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="uc//f8gg";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B2C4606A322;
	Fri,  4 Dec 2026 12:16:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uc//f8gg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00E4D1F000C2;
	Fri,  4 Dec 2026 12:16:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386565;
	bh=UEbDr/gP9+P0A84fiqxS50/umUiyl3Wc6ZpNo9gMy7U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uc//f8ggm4ZCNrKv83opFZUE8IP5MjbrnkDBtAjyuqXB+EMEmbyfy9ZC3KAkD+H84
	 /KvD+lL+eSGS1Yx/92UwHEXXZWXmUuq0D/3fl8eWRJFPF/9iaLy075CmE0W0tYTMAh
	 DTEtp1frt/YNUbd6/iDg2ys2dWtmftkla03UB1nw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alex Kazinsky <a.kazinsky@ideco.ru>,
	Tejun Heo <tj@kernel.org>,
	Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 6.6 1016/1167] blk-iocost: Fix overflow in donation weight calculation
Date: Fri,  4 Dec 2026 19:07:23 +0900
Message-ID: <20261204100728.672040709@linuxfoundation.org>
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

From: Alex Kazinsky <a.kazinsky@ideco.ru>

commit a56d5a485be4a9d52f0d7b3ed0dc3521367cb986 upstream.

hweight_after_donation() receives usage as u32, clamped to the range
[1, WEIGHT_ONE]. Since WEIGHT_ONE is 1 << 16, multiplying it by usage
equal to WEIGHT_ONE wraps the 32-bit unsigned result to zero before
it is passed to div64_s64().

This makes new_hwi zero, which is then clamped to 1, incorrectly
reducing the cgroup's in-use weight to the minimum.

Cast WEIGHT_ONE to s64 before multiplication to preserve the full
product.

Found by Linux Verification Center (linuxtesting.org) with SVACE static
analysis tool.

Fixes: f1de2439ec43 ("blk-iocost: revamp donation amount determination")
Cc: stable@vger.kernel.org
Signed-off-by: Alex Kazinsky <a.kazinsky@ideco.ru>
Acked-by: Tejun Heo <tj@kernel.org>
Link: https://patch.msgid.link/20261113110842.4189035-1-a.kazinsky@ideco.ru
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 block/blk-iocost.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/block/blk-iocost.c
+++ b/block/blk-iocost.c
@@ -1857,7 +1857,8 @@ static u32 hweight_after_donation(struct
 	delta = div64_s64(WEIGHT_ONE * (now->vnow - vtime),
 			  now->vnow - ioc->period_at_vtime);
 	target = WEIGHT_ONE * MARGIN_TARGET_PCT / 100;
-	new_hwi = div64_s64(WEIGHT_ONE * usage, WEIGHT_ONE - target + delta);
+	new_hwi = div64_s64((s64)WEIGHT_ONE * usage,
+			    WEIGHT_ONE - target + delta);
 
 	return clamp_t(s64, new_hwi, 1, hwm);
 }


