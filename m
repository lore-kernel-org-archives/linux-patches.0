Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443804;
	b=O+7y74R0BtI0ZpTzKujjhksNcSZrN2SHzQ95ml3KsGOifjHWekBc1ILAqz+JLLI0dm3w
	 jUKKlJDVJT6d4DwFcEOZRGRpv6Kgz/m8plbLRwSC2K1QCBNioCpbq89yiCxo4v/StfAWO
	 NtVUrMV1rjkLRASWJOUzGKDZpN+1KVzMni82tM7gQGf05uW0JGE+ZL9suWA7gf4WDV5Qj
	 21ErydX/OR2dkFi09dXn6lTPyHcFnOg0Ypk9EiwKrmYZp4yF1AueMvS7DZ6eVSTiVIav/
	 9N7n2hmi8qWrpW9DfaLnaIwPcSahlTsd9upJBgKqz3JnCyOgsXGju40UYFPZT5+gbkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443804;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CSrQwoyd/6Fu/qYgtmprP2xrpdE8hjwRk7kf4cWRq3A=;
	b=47ufvwLDRv717dOmk2OGJxvwKxZ7L+nMbTYGdq680qD3UsDs4rCqQkf+6ye/DKUinR/W
	 pn7LGd0WHYqJFCHyBzBvnHpxQQcRk7Tep8T34cFzb0nD6FsB7o3jTDBQjoUF1eACrQjKC
	 3fc7wriI1xhayfyMXX2mxo8/Dw/8anGEiVm7O7AS5AqqAG63DBuB9lTuA8M0U2Y5TWGFB
	 iEPi72XNMyNr1NHlD/eQXuFEhCkVMqjIR0WbSlkk0x5D/QZ5FWqQ2u0my6UKP+PuGiAwr
	 wy6UpCsI3znEj9Y2yxEqaGF/JSP7PNnOXbl2qv7sFaPwTUaSZGdK1aL3OkU4RIKFl8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OVSm7ngP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 055AC606A31D;
	Wed, 16 Dec 2026 17:56:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OVSm7ngP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5426C1F00936;
	Wed, 16 Dec 2026 17:56:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443803;
	bh=CSrQwoyd/6Fu/qYgtmprP2xrpdE8hjwRk7kf4cWRq3A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OVSm7ngPk3c4n52o38ooDPjRTT/QmNWc6NeoiMEVLqWLJBC2LYe3TJ53WfBl3YT2K
	 cISkJyjUg3FigJAAK2wgz0npFgYdt5mcT/NXRZE/0xLzhw+IKteQaAuLAYjfrOtGEt
	 U7kNKjqayKtmFwGmKSEnNfVuttWwVgdXixDQ9I+U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	David Carlier <devnexen@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>
Subject: [PATCH 6.6 515/631] tracing: Do not cache the event across trace_pipe splice calls
Date: Wed, 16 Dec 2026 15:51:31 +0100
Message-ID: <20261216145307.884652968@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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
@@ -7018,14 +7018,20 @@ static ssize_t tracing_splice_read_pipe(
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
@@ -7049,6 +7055,8 @@ static ssize_t tracing_splice_read_pipe(
 		trace_seq_init(&iter->seq);
 	}
 
+	/* Do not keep a pointer into the ring buffer */
+	iter->ent = NULL;
 	trace_access_unlock(iter->cpu_file);
 	trace_event_read_unlock();
 	mutex_unlock(&iter->mutex);


