Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434978;
	b=KxDnUTXK6M+Tjh8hgjnc7z9jD+LW1c3j/Cc0P8UqRF77s7kpOFgwqIPzN/iofpMwuOAk
	 7DmmaOwrSFX9SjzKmQ9qs8qgVnjhkXL4lRQDlKSvBXm0PITsGBHmTO2EYGRiyBHhi7h5/
	 jKSiD2SQAShrfu2z4JWDjC+Zg0aNkMhrNL3J8OQrPVVILV611tQ+6IOfE63eiGf+QJuYV
	 3IhW51nmvtyBrf7ja2rpoOJ586FfUz++PkqHAReUtZzvIdeMSBkr+rwfgANjcWlF9lG+5
	 YynfB6K5XldcQvNj45RbiAmxSYWV2CIPhww7cwBDfzYyh1zWMe2+EVek7Ihj9uIb0zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434978;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kdfuMutsZvwBgKD6MMGC+eAbXHWQ/RyY0gZYZOl8k5A=;
	b=WJl1IFb9wcAIqoetf6aQbIj/JrVNW226aeKSr2WeaCmANkAFe0mFj/2bXPMWBma+Kvtt
	 wni+yiQK/k29kOHBgTH5NXB87cwRULiDOj1X4Um799LhJQIOvpa/BiN5kR0Y7WHx40Kmg
	 oqOs37gBTOvtVDlTDy77t3UcGZ1DLBzR0k3q5bncDXkGGjKhJNUqVW3mEEOojf6maagrR
	 ubo12DcVhvNUoDXqBN9sT2BnigQXO1Gbk8gsgIAHzQ0/UU5bzCGbtUZujbjZSvcaxJ4t/
	 +j6xCz67F3DpaZ/cwzG3ID+9VmTHoacluSP3Z5sON5iWiqQiP24q5yAU0QZuYB2N/NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WljQ2yi2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F9A9606A320;
	Wed, 16 Dec 2026 15:29:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WljQ2yi2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 71E881F01562;
	Wed, 16 Dec 2026 15:29:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434978;
	bh=kdfuMutsZvwBgKD6MMGC+eAbXHWQ/RyY0gZYZOl8k5A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WljQ2yi24z/pFzTJuDjy8EMAoSrg50g1NRh18uj/HENZTewZeSeRiYMH6vx9nqKGT
	 c5yfmUVYsvlQpOLH6TdR6ise7ag04f666W7+R8WAGMRPzNjkxLX5qBosMLh6ImTxAX
	 ottgvALmrWcEA4vS19f/2EHzigJMGnOAaMbWzkBk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hanxiang Xu <xuhx@hust.edu.cn>,
	Takashi Iwai <tiwai@suse.de>
Subject: [PATCH 7.3 0498/1124] ALSA: ctxfi: wait for a running system-timer callback in the free path
Date: Wed, 16 Dec 2026 15:43:59 +0100
Message-ID: <20261216145354.954747512@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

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


