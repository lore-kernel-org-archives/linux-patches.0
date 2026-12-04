Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383023;
	b=227w20fHfKOYLyW+4iQd8APye9oaUutBf7/Y+ciYHepQkoS6LqEFOH5F6Tzx5qvlFwHw
	 zx7mZX+ULHb19BvNONC++9YzGl1jDwoSxwERD1v5VKuvSo9/O9aHODFR34MmOgmXf2QHJ
	 P/cKnFbexnyVOpE10yf1hkV/IZ/BL+hJvvrowhMWzNOdVvpgLiHO61vC9w6Pb0qtckC1g
	 4htYB/6Bxba6yii8kWfWV5zwpPGSpItud+ni2aMKk7QkmoRJ5JHONlXrwE0SewqzG4dtd
	 Wnwho5JhH1u1yfqd7vlg4Db5qgy1XB8R8sV8kmNKqqk4rJK4gAWM5LFyfusf0FueH8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383023;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Sc6s39/dZf0kTr7hrss/7OCGSFM+1GaElwdq3IqJS60=;
	b=pRkptrB40ZpWu6w33sVyq4oifrYaKOBQphIKN3I6Tu8g6dI6uVnFftxk4N06GbtRTV1f
	 SNAT9HpJxb2WGItOFgYKyquv3X/pt01M0AYV6jYAAlXmuHyNlX3QyRkwWb3gXP8WK/Ekp
	 NfYOlQ8LipV7MPVGTVCQQTdt4NcuUDcZ/E5vuK4SKxlDQeWurSyHy3/srnin/mLHN2kZC
	 7nZEgJ3mq0iIHF+kmptwRmtXbZFHPghgE+wnJQLV379TcFUZevBbCuMPX7QBs5lcRELSd
	 jzGkOV+lHn+r4ADG4Mqe2dFFoNOufwFabMfwubqZWH8IKkDGtM8TVZFuqgTp3Rq/V9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rtzjplkb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87F61606A32C;
	Fri,  4 Dec 2026 11:17:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rtzjplkb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA5251F000C2;
	Fri,  4 Dec 2026 11:17:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383023;
	bh=Sc6s39/dZf0kTr7hrss/7OCGSFM+1GaElwdq3IqJS60=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rtzjplkbUvJUuenwxAFQ0xC1R2l87iKfX6WQ4lnGqFzePloQ1xRkn8vFGDj9Kk+K1
	 WVD4GfHlBl/bB+t2oBqaOqlgZNMqB0Bkpuz+ii13jhlwFHFSVihagUugvVy1PCo4aU
	 Ugv+c9s7srfPpbdQTWjyZV/6VLJu75/EF6a/AtDI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yao Yiqi <yaoyiqi3@huawei.com>,
	Helge Deller <deller@gmx.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 694/703] fbcon: Avoid cancel_delayed_work_sync() in atomic context
Date: Fri,  4 Dec 2026 19:09:53 +0900
Message-ID: <20261204100646.303530653@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: Yao Yiqi <yaoyiqi3@huawei.com>

[ Upstream commit b3a3f241dace3d4a775e1401b53a3f6d304534f0 ]

fbcon_cursor() can be reached from the console printing path, which runs
in atomic context. When the VT software cursor is enabled
(vc_cursor_type & CUR_SW), it calls fbcon_del_cursor_work(), which uses
cancel_delayed_work_sync() and therefore may sleep.

With CONFIG_DEBUG_ATOMIC_SLEEP enabled, the following is reported:

  BUG: sleeping function called from invalid context at kernel/workqueue.c:4722
  in_atomic(): 1, irqs_disabled(): 1, non_block: 0
  ...
  __cancel_work_sync
  fbcon_del_cursor_work
  fbcon_cursor
  hide_cursor
  vt_console_print
  console_unlock
  ...

Make the default helper safe: fbcon_del_cursor_work() only stops
blinking, using cancel_delayed_work(), which is allowed in any context.
Every "stop blinking" call site keeps using it, including fbcon_cursor().
Only fbcon_release(), which is about to free @par and must ensure that no
callback is still using it, calls the separate
fbcon_del_cursor_work_sync(). New call sites therefore get the safe
variant by default.

cancel_delayed_work() does not wait for a callback that is already
running. Since fb_flashcursor() re-arms itself, a callback that has
already been dequeued by process_one_work() can queue the work again
after fbcon_del_cursor_work() returns. Add a cursor_blink_on flag to
struct fbcon_par: fbcon_add_cursor_work() sets it, fbcon_del_cursor_work()
clears it, and fb_flashcursor() checks it after taking console_lock and
returns without drawing or re-arming once blinking has been stopped.
Keep the requeue inside the console_lock section so that the flag check
and the requeue are not split by a concurrent stop.

Fixes: 3b0fb6ab25dd ("fbcon: Use delayed work for cursor")
Cc: stable@vger.kernel.org
Assisted-by: Opencode:deepseek-v4.1-flash
Signed-off-by: Yao Yiqi <yaoyiqi3@huawei.com>
Signed-off-by: Helge Deller <deller@gmx.de>
[ sashal: Replaced par->bitops->cursor(...) in the patch context with this tree's par->cursor(...) call, since the bitops indirection doesn't exist here; the fix itself is unchanged. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/video/fbdev/core/fbcon.c |   41 +++++++++++++++++++++++++++++++++------
 drivers/video/fbdev/core/fbcon.h |    1 
 2 files changed, 36 insertions(+), 6 deletions(-)

--- a/drivers/video/fbdev/core/fbcon.c
+++ b/drivers/video/fbdev/core/fbcon.c
@@ -391,7 +391,8 @@ static void fb_flashcursor(struct work_s
 	if (par->currcon != -1)
 		vc = vc_cons[par->currcon].d;
 
-	if (!vc || !con_is_visible(vc) ||
+	if (!par->cursor_blink_on ||
+	    !vc || !con_is_visible(vc) ||
 	    fbcon_info_from_console(vc->vc_num) != info ||
 	    vc->vc_deccm != 1) {
 		console_unlock();
@@ -403,25 +404,53 @@ static void fb_flashcursor(struct work_s
 	par->cursor(vc, info, enable,
 		    get_fg_color(vc, info, c),
 		    get_bg_color(vc, info, c));
-	console_unlock();
 
+	/*
+	 * Re-arm under console_lock so that a concurrent
+	 * fbcon_del_cursor_work() cannot race with this requeue.
+	 */
 	queue_delayed_work(system_power_efficient_wq, &par->cursor_work,
 			   par->cur_blink_jiffies);
+	console_unlock();
 }
 
 static void fbcon_add_cursor_work(struct fb_info *info)
 {
 	struct fbcon_par *par = info->fbcon_par;
 
-	if (fbcon_cursor_blink)
-		queue_delayed_work(system_power_efficient_wq, &par->cursor_work,
-				   par->cur_blink_jiffies);
+	if (!fbcon_cursor_blink)
+		return;
+
+	par->cursor_blink_on = true;
+	queue_delayed_work(system_power_efficient_wq, &par->cursor_work,
+			   par->cur_blink_jiffies);
 }
 
+/*
+ * Stop the cursor blink.
+ *
+ * Does not wait for a callback that is already running, so it is safe to
+ * call from any context.
+ *
+ * console_lock serializes this with the requeue in fb_flashcursor();
+ * otherwise a running callback could re-arm the work.
+ */
 static void fbcon_del_cursor_work(struct fb_info *info)
 {
 	struct fbcon_par *par = info->fbcon_par;
 
+	par->cursor_blink_on = false;
+	cancel_delayed_work(&par->cursor_work);
+}
+
+/*
+ * Stop the cursor blink and wait for a running callback to finish before
+ * @par is freed.  May sleep, only for teardown paths.
+ */
+static void fbcon_del_cursor_work_sync(struct fb_info *info)
+{
+	struct fbcon_par *par = info->fbcon_par;
+
 	cancel_delayed_work_sync(&par->cursor_work);
 }
 
@@ -729,7 +758,7 @@ static void fbcon_release(struct fb_info
 	if (info->fbcon_par) {
 		struct fbcon_par *par = info->fbcon_par;
 
-		fbcon_del_cursor_work(info);
+		fbcon_del_cursor_work_sync(info);
 		kfree(par->cursor_state.mask);
 		kfree(par->cursor_data);
 		kfree(par->cursor_src);
--- a/drivers/video/fbdev/core/fbcon.h
+++ b/drivers/video/fbdev/core/fbcon.h
@@ -77,6 +77,7 @@ struct fbcon_par {
 	int    graphics;
 	int    save_graphics; /* for debug enter/leave */
 	bool   initialized;
+	bool   cursor_blink_on;
 	int    rotate;
 	int    cur_rotate;
 	char  *cursor_data;


