Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383045;
	b=NPEzerv9f5MezFmum10EuraYuWfy2JGqr0YW3/4tFFbb8lU6qD53uguq0rnMD1NaqLbl
	 LNiBH5XGCkirfYp4LWushNzxpztiOqyM+QVBs4mHUz3UQ9vFnA7FwRpHa26qGBY9UCbUP
	 bh3jhjqMpb7fiMfeXn+IxubbMrX3u3g24NsV3VSfsMMReB80mYgEoEieXvavRkhA4pENy
	 kfw06PJ6d+32cUYwFbFwAEPW7rLj5qWsopvZDZyb6No6jGBwDM9rYaeX4KnI58eapURUg
	 1Wy3fSzvSWfcH9RTtrbSePJQnC1+poZl4Ah29r1/Hb/GACSBiY5IPIfHn001Q2zpNQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383045;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tqE2WW5RGUfdYzEkZIhoDfmpYYRqVkoKh+NOyR4FKmE=;
	b=24VmrXMwO8xChRjHvVBB/VCT1Y5sRgcpMd+miSHK6NOtz3HwW9SqY0XisQ0bXBnMw3Ih
	 gJ8DI6E4uoFgJG+ZP+i8VPiIuE4qUcs71mXKgCgQAiQhERQUB/EyUbtgfjXO4a4dVhWvv
	 olf+wnNmCwcKKG55IPgsm9QUD95WxcjkghFkSTtCl41x+27KvfSVezW313jrZMY1KPnB1
	 Na4QFMFS3Fgxj3SFvB31T22YJbmkU9hrm0+Iwh8OR6w+2bZ1nBzMZ5NH+qjqds4KQD4+u
	 x7OBhL1JtSY6CuWVBeih6BOpbjfSLk8yFdbtH/5Waax2YUftBmrOy21umw/b7w3GNoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="H/o8Vh+Z";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF102606A32C;
	Fri,  4 Dec 2026 11:17:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=H/o8Vh+Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08FB41F00A0B;
	Fri,  4 Dec 2026 11:17:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383045;
	bh=tqE2WW5RGUfdYzEkZIhoDfmpYYRqVkoKh+NOyR4FKmE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=H/o8Vh+ZHEtXxCWfXrxcxuEvxKfYBnj2Q2zOrKJJT5ik1xal16K+Co9AHT6k+tQsK
	 3KE7CRzy3H7E1MHl8eT2f5P23UwCcyfCIwK7RrhO1gShW6RF/y5zkz/9hJm/F4/V/V
	 lKcVEb0LSL/7rGhEk3W0eSPYRJEdL7V3CgMwZrmE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Paulo Alcantara <pc@manguebit.org>
Subject: [PATCH 6.18 701/703] smb: client: dont retry failed writes forever regardless of mount options
Date: Fri,  4 Dec 2026 19:10:00 +0900
Message-ID: <20261204100646.494275022@linuxfoundation.org>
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

From: Paulo Alcantara <pc@manguebit.org>

commit bb203c9af62adb59d82e8ecb715e778329e3b771 upstream.

smb2_writev_callback() marks a write for retry whenever the server fails
it with a replayable status, ignoring smb2_should_replay() and so the
hard and retrans mount options.  The latter is only used to decide on a
backoff, so on a soft mount with no retrans, a server that keeps failing
a write with e.g. STATUS_INSUFFICIENT_RESOURCES gets it resent forever,
thousands of times per second, hanging anything waiting on its
writeback:

  smb3_write_err: R=005c359e[2] ... offset=0x27000 len=0xfdf0 rc=-11
  (569410 times in 255 seconds, same subrequest, no growing delay)

Only retry such writes when cifs_io_should_replay() allows it, as already
done for send errors in smb2_async_writev(), otherwise let them fail.
Writeback thus keeps retrying them with backoff, within its retry
window.  Base the decision on the result of this attempt rather than on
wdata->result, which is never reset on success and may hold the error of
a previous attempt.

Writes cut short by a reconnect get retried regardless too.  Have
writeback ones go through cifs_io_should_replay() as well, so that they
back off and soft mounts give up on them after the retry window, as on
other replayable errors.  Other writes cut short keep being retried,
without spending the mount's retries, but as replays, since they may
have reached the server, unless umount -f stopped them, which fails them
with -EIO.

Fixes: 2c1238a7477a ("cifs: make retry logic in read/write path consistent with other paths")
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/smb/client/smb2pdu.c |   25 ++++++++++++++-----------
 1 file changed, 14 insertions(+), 11 deletions(-)

--- a/fs/smb/client/smb2pdu.c
+++ b/fs/smb/client/smb2pdu.c
@@ -5019,6 +5019,7 @@ smb2_writev_callback(struct mid_q_entry
 	};
 	unsigned int rreq_debug_id = wdata->rreq->debug_id;
 	unsigned int subreq_debug_index = wdata->subreq.debug_index;
+	bool cut_short = false;
 	ssize_t result = 0;
 	size_t written = 0;
 
@@ -5032,10 +5033,7 @@ smb2_writev_callback(struct mid_q_entry
 		credits.instance = server->reconnect_instance;
 		result = smb2_check_receive(mid, server, 0);
 		if (result != 0) {
-			if (is_replayable_error(result)) {
-				trace_netfs_sreq(&wdata->subreq, netfs_sreq_trace_io_retry_needed);
-				__set_bit(NETFS_SREQ_NEED_RETRY, &wdata->subreq.flags);
-			} else {
+			if (!is_replayable_error(result)) {
 				wdata->subreq.error = result;
 				trace_netfs_sreq(&wdata->subreq, netfs_sreq_trace_io_bad);
 			}
@@ -5073,12 +5071,9 @@ smb2_writev_callback(struct mid_q_entry
 		break;
 	case MID_REQUEST_SUBMITTED:
 		trace_netfs_sreq(&wdata->subreq, netfs_sreq_trace_io_req_submitted);
-		__set_bit(NETFS_SREQ_NEED_RETRY, &wdata->subreq.flags);
-		result = -EAGAIN;
-		break;
+		fallthrough;
 	case MID_RETRY_NEEDED:
-		trace_netfs_sreq(&wdata->subreq, netfs_sreq_trace_io_retry_needed);
-		__set_bit(NETFS_SREQ_NEED_RETRY, &wdata->subreq.flags);
+		cut_short = true;
 		result = -EAGAIN;
 		break;
 	case MID_RESPONSE_MALFORMED:
@@ -5131,9 +5126,17 @@ smb2_writev_callback(struct mid_q_entry
 	wdata->credits.value = 0;
 
 	/* see if we need to retry */
-	if (is_replayable_error(wdata->result) &&
-	    cifs_io_should_replay(wdata))
+	if (is_replayable_error(result) &&
+	    ((cut_short && wdata->rreq->origin != NETFS_WRITEBACK &&
+	      !cifs_io_stopped(wdata)) ||
+	     cifs_io_should_replay(wdata))) {
 		wdata->replay = true;
+		trace_netfs_sreq(&wdata->subreq,
+				 netfs_sreq_trace_io_retry_needed);
+		__set_bit(NETFS_SREQ_NEED_RETRY, &wdata->subreq.flags);
+	} else if (cut_short && cifs_io_stopped(wdata)) {
+		result = -EIO;
+	}
 
 	cifs_write_subrequest_terminated(wdata, result ?: written);
 	release_mid(mid);


