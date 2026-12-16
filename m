Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438686;
	b=xW0n/WKJ4RLkrY1qF9w6FwVQN/US9nW7MGXliRTtERhHgNum01yP3ijmC6Aq6YMDvsiF
	 600GIBm2jG6fzuRHM1YLGaCWMDjP82MCJO4lEtOIFzXUn2+s1TphXWzZ+eAs4mOU7nrTd
	 tBfVSmQmc2losyJ/09Lprfwo8jtFMIM+I1AHTYRd60KqNZE1phAFm2nxRKIK+uYqGT2G/
	 ALZvtHC7WXqA4DNI0S5Yq263kpB/AkSThy566GpQHY1AGxORAZNwl0mQGd8VZKKetFH94
	 Pq2Sl8gS+C8RGql7kxLrjXAtYzgumtTqC1XyWmQ9j/kcj+Lp1VWoavFY51aTW6BZ2Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438686;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QfGWKrw/oMiRHxxVPWkuwAq4B2mGj2JWoaIwfa5+pno=;
	b=yqB+1JHfyoJdyUQbUFQAdCfiiZBG4w6V1LsywBIf3BD8+gvwvo7N9k8X3/UturR5nUKc
	 Qhl0db4Pgv12gvJO+zthD6NT8I0E2LjkfvYWbmrTULPNmBzylLZ2GJUg8h6msRDP6B1th
	 O04gZUbI+t7VkwtzHQmWIjjsXWuMRGy+R1kYOB5p7x+2uDdTjyI/uZ4GwGvP0x1yTgST4
	 E5Y3rx+rXcW35bEMRriWvaO0rVBQ/QLx0A6WJIgXUu1V0sPKxfHtpc1BnO61bXilitCiI
	 aFDdpx7EeEBN4TPi9XVnBRJRVlRTXjgwjEdsuDlzitvc9EmcGHNjLzzAT/x+/2SpF1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0d71t7vf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8093F606A320;
	Wed, 16 Dec 2026 16:31:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0d71t7vf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D482D1F00936;
	Wed, 16 Dec 2026 16:31:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438686;
	bh=QfGWKrw/oMiRHxxVPWkuwAq4B2mGj2JWoaIwfa5+pno=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0d71t7vfTabkACzgdxNBytM3geZjyd5za0z5e9Gmt9pmipA10WLfxH9da/rj71vWo
	 Za3PkWQd6xhWYtEbl66+FSjxGvUA2DwfP/QHnDTgdvGxD12DhV+WuwBsB+uYl289+9
	 QqjUhL2RbxAhM0DG67nHz3wKJku0UgrjkHHy+kEo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hanxiang Xu <xuhx@hust.edu.cn>,
	Takashi Iwai <tiwai@suse.de>
Subject: [PATCH 6.18 429/986] ALSA: ctxfi: wait for a running system-timer callback in the free path
Date: Wed, 16 Dec 2026 15:44:48 +0100
Message-ID: <20261216145339.406393721@linuxfoundation.org>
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

From: Hanxiang Xu <xuhx@hust.edu.cn>

commit 0d5c191586820816616028040f7facb21c2ecef9 upstream.

Currently, ct_systimer_free is aliased to ct_systimer_prepare, which
calls timer_delete_sync_try(). While ct_systimer_prepare() must remain
non-sleeping because it can run under the PCM stream lock, using
timer_delete_sync_try() in the free path is unsafe: if the timer
callback is concurrently running on another CPU, timer_delete_sync_try()
returns -1 without waiting for completion. The caller then proceeds to
free the ct_timer_instance object, resulting in a use-after-free in the
still-running timer callback.

Replace the ct_systimer_free macro with a dedicated function that calls
timer_shutdown_sync(), which waits for any running callback to finish
and prevents the timer from being rearmed before the instance is freed.

Cc: <stable@vger.kernel.org>
Signed-off-by: Hanxiang Xu <xuhx@hust.edu.cn>
Link: https://patch.msgid.link/20261126202600.1-1-xuhx@hust.edu.cn
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 sound/pci/ctxfi/cttimer.c |    8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

--- a/sound/pci/ctxfi/cttimer.c
+++ b/sound/pci/ctxfi/cttimer.c
@@ -111,11 +111,17 @@ static void ct_systimer_stop(struct ct_t
 
 static void ct_systimer_prepare(struct ct_timer_instance *ti)
 {
+	/* non-sleeping: also runs under the PCM stream lock */
 	ct_systimer_stop(ti);
 	timer_delete_sync_try(&ti->timer);
 }
 
-#define ct_systimer_free	ct_systimer_prepare
+static void ct_systimer_free(struct ct_timer_instance *ti)
+{
+	/* may sleep: wait for a callback running on another CPU */
+	ct_systimer_stop(ti);
+	timer_shutdown_sync(&ti->timer);
+}
 
 static const struct ct_timer_ops ct_systimer_ops = {
 	.init = ct_systimer_init,


