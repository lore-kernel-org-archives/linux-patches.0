Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386684;
	b=RNp+k5YjzXc9i/E6PxkGH82zBWYAAwK+vVoPypDislZb91GC4j+zQVSX4LKfdm50M5DQ
	 Ch2cQo46l6R3OQ78p6LWhjilv18IRIryUTE1D0kplnP6+JQxn+cDb2ngbNmoqc7PwH5z2
	 raIaG7nku8iyoTIs0v/rpCvs7vqjLPUHvV+bFxsjMTreLbfxekRGEV0vrxfkgt3ZNMRUM
	 P3YlgG67Pwgx74rm1+k+oddI1TcsPMSuvSRTm6m+xdOKwsuGCS+dj33gn7GdICGqrfEYC
	 7nIV6w1x60jf8uoiWqrtYMdPa2LypPlyA1BkV6ZvgAjEIsIGJFn32P+SMsq8J1ytyow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386684;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=i6xpDcii3o9BkDyIbJF/qf4IHu6gRfrGhLXlmjhqqYI=;
	b=rQjuZs1i7D9P8g5Q7IfBovNeQTZVmDriZ328WCE8tCZQyVXmlVsWP0/eCUxRN/7HS2Oi
	 1BmkdYQR2x17fQpCJ9HstPTNeaaEQY9wsIcGMvz+hjdBxi6HePf0Bq79UkwVwqHijmBFx
	 nd3MChBvdgas9chjpZutd1BaA8u39PZYJvHQjgTws06EWkwwbb0i41+hUpvP+K2c/rc++
	 tYePS1Xt765ylfRIzckGE/B073U/fVtBZBbVw+cbFTcdhWGFikBrFeQ7Fa9ew2RSC6FHe
	 xdJBo2VGtHPlnkOibOxpUxuiWWk15xD4KkGbbjTEnPnESrnawX/5gdCiUWV/a+u+pcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=es3N4rNE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B48F3606A322;
	Fri,  4 Dec 2026 12:18:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=es3N4rNE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B4E71F000C2;
	Fri,  4 Dec 2026 12:18:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386684;
	bh=i6xpDcii3o9BkDyIbJF/qf4IHu6gRfrGhLXlmjhqqYI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=es3N4rNEaetuRTG8mjxMN23njoeHpXD1O26brEIVURH3hipeDv//1McAvAgIfB76/
	 eloX6d5EzhTjw7yKJJ0hxBIvAJRgGVfco7iBJHEH/GsMsL6TOB0qb1bywr8k/uWmq+
	 AwjlqXHrVBHEMufT8AACB5V+EaYunmPIo8gWO640=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Aveline Noir <jm5905938@gmail.com>,
	SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Wang Xiaolei <xiaoleiwangxiaolei@gmail.com>
Subject: [PATCH 6.6 1067/1167] mm/damon/core: reset watermark wait state on each iteration
Date: Fri,  4 Dec 2026 19:08:14 +0900
Message-ID: <20261204100729.990863140@linuxfoundation.org>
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

From: Aveline Noir <jm5905938@gmail.com>

commit 5fe092741502770107a0be7b3885ce55f7761f01 upstream.

Patch series "mm/damon: fix watermark state, kunit pid leak and selftest
fake pass".

Three hotfixes for core, kunit and selftest.  Fix kdamond deactivation
from missed watermark reset with patch 1.  Fix pid leak in kunit test
with patch 2.  Fix a selftest wrongly passing when it should skip, with
patch 3.

Note for reviewers.  This series is a collection of fixes that were
initially developed by different people.  Changelog is in each patch.


This patch (of 3):

Found while reviewing the DAMON source code that if an online commit
removes all schemes while kdamond is waiting for watermark activation,
the scheme loop becomes empty but min_wait_time keeps the previous
positive value.  kdamond then keeps sleeping instead of resuming
monitoring without schemes.

The way to wake up the kdamond again without DAMON is bit complicated.
Install a scheme having watermarks that can activate the kdamond again,
and remove the scheme again.  Doable but cumbersome and complicated.

Initialize min_wait_time and init_wait_time on each loop iteration so
the wait is calculated from the current schemes and an empty scheme
list resumes monitoring.

Link: https://lore.kernel.org/20261102144627.88843-1-sj@kernel.org
Link: https://lore.kernel.org/20261102144627.88843-2-sj@kernel.org
Fixes: da87878010e5 ("mm/damon/sysfs: support online inputs update")
Signed-off-by: Aveline Noir <jm5905938@gmail.com>
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: SJ Park <sj@kernel.org>
Cc: Wang Xiaolei <xiaoleiwangxiaolei@gmail.com>
Cc: <stable@vger.kernel.org> # 5.19.x
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 mm/damon/core.c |    5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -1467,10 +1467,11 @@ static int kdamond_wait_activation(struc
 {
 	struct damos *s;
 	unsigned long wait_time;
-	unsigned long min_wait_time = 0;
-	bool init_wait_time = false;
 
 	while (!kdamond_need_stop(ctx)) {
+		unsigned long min_wait_time = 0;
+		bool init_wait_time = false;
+
 		damon_for_each_scheme(s, ctx) {
 			wait_time = damos_wmark_wait_us(s);
 			if (!init_wait_time || wait_time < min_wait_time) {


