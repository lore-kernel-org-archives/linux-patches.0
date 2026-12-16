Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441929;
	b=unBhkIlV9EAadV7JKOKfp0eowUmHGDzwZsBhbmz2cZobCOtrY0yF/2ZknoF33ak9vKBJ
	 GaUrtmoYXMBhocgoODqxZoVZyfRTZGQ2tIE7uxAVhVbTiJc099Qy8TdCEK1Sq5E5yNa/k
	 0ZAvg++TGhoHq297OgXAIQdiT9OuQ3vacfeYNh9K1Shlj0L0dOVKUEuWGqIa/GvZ3Zt6b
	 tKYwMTfWY6VwnhMRzbteWpcmLZSVHXJcDnPSsGRtVwIHSktcfNBGoAvHSmgUZGjjBzABI
	 znwy6TpqUtldd9LgFpVB5mbe/3q0CYZhCSSJ6sEyLi7/8NgBXunzZ4osVuzzI1SfYqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441929;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ndK1R9jQpxhi6RkUuKHmY4VpTHwskhj11lCk3ni3oQU=;
	b=tAQAO44ul/LFUKzgF1NzDmAqDOady7C6CvgqIeKzrhAyae/qrLKU/Ti/be7RVV+n0vzN
	 56pb0JL+TD+VEP1PuCGO00MtKJ1+L70axV8mSaUT8QHTlMQVxeZ/S9TbasKrVkg57Op5M
	 ReL9NJPplC1oDu90yaP3Fo5mYyxkA7+OI8ys09WG5rrmWyrzcSzcXS0X5abqNfFiaBKNH
	 A7rxHVlCdEXKp78ve7i5gzOm7dGCr3Y+3HIqrHjDvg5FKoyI7zh25ZrRHnUF1cavltGkM
	 ScdL0x3ahj+fVAOG51V4GZm0JQJq5w2Z2sgGo+LWO151PX7ctF75OWtLL8/zu6Vvdgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Smt0EII/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84F1B606A320;
	Wed, 16 Dec 2026 17:25:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Smt0EII/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3F861F00936;
	Wed, 16 Dec 2026 17:25:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441929;
	bh=ndK1R9jQpxhi6RkUuKHmY4VpTHwskhj11lCk3ni3oQU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Smt0EII/ocsz9C+zqec37hFg+vef7TqBEPDtVG5xTzk1I41VsPus6o432GEIO5V8G
	 KQAy38JsxpjWIkpcMTFvdcpqxk96ZuR2gsFraQ1dAUUnNFR5p5w9VES70PTMZ3AHqu
	 4f4jcUdT/bIOEqSRvlqLm6r72f/Fi42ryo6AEtZ8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	David Carlier <devnexen@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>
Subject: [PATCH 6.12 600/747] tracing: Do not cache the event across trace_pipe splice calls
Date: Wed, 16 Dec 2026 15:51:10 +0100
Message-ID: <20261216145321.796371850@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: David Carlier <devnexen@gmail.com>

commit fcf0f6e4347a7e4e9f794bba6cc8c3440a2af49e upstream.

tracing_fill_pipe_page() leaves iter->ent set when an event does not
fit, and the next splice prints it without looking it up again. The
reader page it points into can be freed in between, for instance by a
write to buffer_subbuf_size_kb.

Look the event up on every call under the reader locks and clear
iter->ent before dropping them.

Cc: stable@vger.kernel.org
Fixes: 3c56819b14b0 ("tracing: splice support for tracing_pipe")
Link: https://patch.msgid.link/20261204185056.207092-1-devnexen@gmail.com
Signed-off-by: David Carlier <devnexen@gmail.com>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/trace/trace.c |   16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

--- a/kernel/trace/trace.c
+++ b/kernel/trace/trace.c
@@ -6664,14 +6664,20 @@ static ssize_t tracing_splice_read_pipe(
 	if (ret <= 0)
 		goto out_err;
 
-	if (!iter->ent && !trace_find_next_entry_inc(iter)) {
+	trace_event_read_lock();
+	trace_access_lock(iter->cpu_file);
+
+	/*
+	 * An event that did not fit in the previous call was not consumed
+	 * so we look it up again in case the buffer changed in the meantime.
+	 */
+	if (!trace_find_next_entry_inc(iter)) {
+		trace_access_unlock(iter->cpu_file);
+		trace_event_read_unlock();
 		ret = -EFAULT;
 		goto out_err;
 	}
 
-	trace_event_read_lock();
-	trace_access_lock(iter->cpu_file);
-
 	/* Fill as many pages as possible. */
 	for (i = 0, rem = len; i < spd.nr_pages_max && rem; i++) {
 		spd.pages[i] = alloc_page(GFP_KERNEL);
@@ -6695,6 +6701,8 @@ static ssize_t tracing_splice_read_pipe(
 		trace_seq_init(&iter->seq);
 	}
 
+	/* Do not keep a pointer into the ring buffer */
+	iter->ent = NULL;
 	trace_access_unlock(iter->cpu_file);
 	trace_event_read_unlock();
 	mutex_unlock(&iter->mutex);


