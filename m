Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389287;
	b=tr7KAf+wwYQ3Mg9hplolHDtouJ16c8Hf8MxeWos2/klRbTdJNWd0lAqimRNRtLsbyE7v
	 rtV09QhnyGTxnyMe6IwXSDRhxQQZGjS46pTlFrT1Z9JFflu3DzFRyRtqsKOc2o2Vw0iub
	 TX7X6bC6DYFtYl7O8Pmop4zSKDdGEh2OPvbOkOy7r+tJZLZUHtY8omSHtcyDTS37K6bhD
	 1jDA78yzIGsguHOEhxhv7597WxC5OCNeEbCav57FGbWHgl5iLxGFs6VbY3oOe1U9tGLzV
	 Nl+J2QcdU29QPDEZYWVTjWpFwgNVV7y6obYP1RYPyvZV0uMSMQFug3mM2Xng6CXT3Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389287;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uozaSWVN0o665SLo6+kLFZm9E5D+/Mg6rlBuqPhlQgM=;
	b=N8q0N4IyZT5zc2aUtdAGqPrda2NveuT83xCVuWrGVdR9TluPI5AdfGlgtucI1hKRNSII
	 8Fqa+XColCXzahnEA9Gzk67yXHEhH8Y+YHW06PBu9nLJe47yoxPkjLdJZaKiNTZOj/Lqd
	 tpgkt2EgQVQwr0qrd2rUH05zbN++oE2ruuX0c78YdTm9YA9Xcg03Jayy3gOkPcjVxW6gW
	 6rlCQET79peQ1t0y59dLof54Gg5l6MGWdyGZTV9kPKoYZleJdOvUQ5hnLeC3n+WfYUF6t
	 LPL1Nn5yU4W1clgPNUgVk+QPHh/nLXq4I+MJprRt2YN6Ie+U0gk+7xj4fC2jsa+HzFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tFJgaTEJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08519606A322;
	Fri,  4 Dec 2026 13:01:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tFJgaTEJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3053B1F00897;
	Fri,  4 Dec 2026 13:01:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389286;
	bh=uozaSWVN0o665SLo6+kLFZm9E5D+/Mg6rlBuqPhlQgM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tFJgaTEJ3vEaQvsb3v3HTecu6tE4ZIieFVo7xeri6vLkYuavj3mx5o7yNChq/swME
	 528Q0dAeLP50B7uFdjiuHxGPvK5fI3q/zMz5cKAq2gXfEEZJ3Z2/yt8NQXvXdt4W0h
	 NVrdqB7+gyG0QvbA6nG0tOg8iQDxzD3TthJ53sxY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>,
	YuanZhe Liu <25031212351@stu.xidian.edu.cn>,
	Ruben Wauters <rubenru09@aol.com>
Subject: [PATCH 6.1 0895/1059] drm/gud: avoid divide error in gud_stats_debugfs
Date: Fri,  4 Dec 2026 19:07:06 +0900
Message-ID: <20261204100707.194183727@linuxfoundation.org>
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

From: YuanZhe Liu <25031212351@stu.xidian.edu.cn>

commit 431c2dffd2b7c1240a6e579f0c74104cd2e17329 upstream.

gud_stats_debugfs() computes the compression ratio by dividing the
accumulated uncompressed length by stats_actual_length. That counter is
zero until the first framebuffer flush has completed, so reading the
stats debugfs file on a display which negotiates LZ4 compression raises
a divide error before any frame has been sent. The wrap-around reset in
gud_flush_rect() also clears the counter for a moment, which a
concurrent read can observe.

Copy the counter into a local variable and skip the ratio computation
when it is zero.

Fixes: 40e1a70b4aed ("drm: Add GUD USB Display driver")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
Acked-by: Ruben Wauters <rubenru09@aol.com>
Link: https://patch.msgid.link/20261029073311.14556-1-25031212351@stu.xidian.edu.cn
Signed-off-by: Ruben Wauters <rubenru09@aol.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/gud/gud_drv.c |   13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

--- a/drivers/gpu/drm/gud/gud_drv.c
+++ b/drivers/gpu/drm/gud/gud_drv.c
@@ -341,10 +341,17 @@ static int gud_stats_debugfs(struct seq_
 	seq_puts(m, "\n");
 
 	if (gdrm->compression) {
+		u64 actual_length = gdrm->stats_actual_length;
 		u64 remainder;
-		u64 ratio = div64_u64_rem(gdrm->stats_length, gdrm->stats_actual_length,
-					  &remainder);
-		u64 ratio_frac = div64_u64(remainder * 10, gdrm->stats_actual_length);
+		u64 ratio, ratio_frac;
+
+		if (!actual_length) {
+			seq_puts(m, "Compression ratio: n/a\n");
+			return 0;
+		}
+
+		ratio = div64_u64_rem(gdrm->stats_length, actual_length, &remainder);
+		ratio_frac = div64_u64(remainder * 10, actual_length);
 
 		seq_printf(m, "Compression ratio: %llu.%llu\n", ratio, ratio_frac);
 	}


