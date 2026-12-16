Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439239;
	b=fzRrylV0sApb/jpeVzmXFJ2KAxAoNR/kG5W+E7wDLXreEugSIv+E/O1wTMPqB5pd/KNp
	 TNzPKHO8fQ1XtqrF3UalpD+JVRBur5wYlFQc3oEiJXebiBXwUdixTkPIa0PLOCTDFVtQB
	 uw1GqVE0Ow5m7dA/JC430t7XwgzT19itQRVbb6wFqo8RdFfWaBEfVqf0kHZqUw7eHCXtl
	 niGU2F1QTZDjLe982uaKWrErbU8kBuo3kj0uKl3s6Pyl4+0hA4SFAkOVtfZaZRDyvRl6U
	 X1VPd0YC8afeTnQRI8jJL695QDWtMMpf0nKfNfo+1cQkpEDo6k2nEZepcixc31JDkzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439239;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ebHm6cRVBe5YY48kcixefNlSI52eVRdCbpHjQSMfUpM=;
	b=akTgO9BLvk0Yv1l7oxndIFk7bYG5N4h3jDLdUFblO7EMfJUxcBlW8Lhbry3dX4G0Y8SH
	 wP1YiyGPZjePfFsTEZDkquBBjngIu08z0DrpG2Znllhd8G5HwJYxfSeLx5UwnT4zBbn2i
	 dmYLqRFJ8hwL8mae2qo0WJ6tr3UEX4tMGj9hhZaPFCUbkWy/qm+W2TP/4EWSEKU22ubDE
	 fMznjI3f/rRuLpyUKWiO7/5L8bwXQeo+eaRXnpKQ10ZE/h6oHBcSHMUlCoyXVp7C1Y2Ol
	 D8NC6HT4Tu193i51nnNT5/4OV9M9GIPZOKdVJFcYRD95Rfcre5+mSDqsFSEp10EeqUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kIVTHlhk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B750606A320;
	Wed, 16 Dec 2026 16:40:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kIVTHlhk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C69B1F0156B;
	Wed, 16 Dec 2026 16:40:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439239;
	bh=ebHm6cRVBe5YY48kcixefNlSI52eVRdCbpHjQSMfUpM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kIVTHlhkFQ7xLYp/iwbyoNcZ8emJIjnAfQ4DP8gZIKX250H9uM2sIJFPxreBwTrEJ
	 NrXRq5TmGtiTiP2gZydKFo1EJV8+15ZP1eQHW66MXgQBwGQ5RTuuF6M5hgnQ6OT2H/
	 bVMBmW8tWmA52T3iTkTRAD95qriwH5Hy6MaA41CQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Yehyeong Lee <yhlee@isslab.korea.ac.kr>
Subject: [PATCH 6.18 625/986] usb: gadget: f_tcm: put the overlapped commands request back on ep_cmd
Date: Wed, 16 Dec 2026 15:48:04 +0100
Message-ID: <20261216145343.882223889@linuxfoundation.org>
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

From: Yehyeong Lee <yhlee@isslab.korea.ac.kr>

commit 9c655fa88d2948929c34a94efffe9abf57813ff2 upstream.

When usbg_cmd_work() confirms an overlapped command tag it returns the
duplicate command's slot to the session tag pool and cancels the active
command's transfer, but it never hands the duplicate's own request back to
ep_cmd.  The two sanity exits just above it pass that request to
usbg_submit_command(), and the status path gives the active command's
request back once its response has been sent, so only this path drops one.

The request is not leaked - it stays in fu->cmd[] until uasp_free_cmdreq()
frees it - but it stops being posted, so the gadget can receive one COMMAND
IU fewer for the rest of the alternate setting.  There are USBG_NUM_CMDS of
them, and a host spends one by sending two COMMAND IUs with the same tag,
so the command endpoint ends up with nothing posted and no command is
received at all.  There is no memory error to catch here, so count the
posted requests instead: on a dummy_hcd gadget in UAS mode the count falls
by one per overlap and reaches 0 after 32, and the gadget then answers none
of four following commands, while with this patch 33 overlaps leave the
count at 33 and all four are answered.  Three fresh boots per arm.

Take the request pointer before the slot goes back to the pool, because
from then on it can belong to a new command, and queue it after the abort
so that nothing else in the path moves.  A queue that fails leaves the
request in fu->cmd[] for uasp_free_cmdreq(), as at the other two sites that
post to ep_cmd after setup.

Fixes: 29ed17053872 ("usb: gadget: f_tcm: Check overlapped command")
Cc: stable <stable@kernel.org>
Signed-off-by: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
Link: https://patch.msgid.link/20261119140641.2768465-1-yhlee@isslab.korea.ac.kr
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/gadget/function/f_tcm.c |    9 +++++++++
 1 file changed, 9 insertions(+)

--- a/drivers/usb/gadget/function/f_tcm.c
+++ b/drivers/usb/gadget/function/f_tcm.c
@@ -1275,6 +1275,7 @@ skip:
 		struct uas_stream *stream = NULL;
 		struct hlist_node *tmp;
 		struct usbg_cmd *active_cmd = NULL;
+		struct usb_request *req;
 
 		se_sess = cmd->fu->tpg->tpg_nexus->tvn_se_sess;
 
@@ -1319,6 +1320,12 @@ skip:
 		}
 
 		/*
+		 * Take the request before the slot goes back to the pool; it
+		 * is queued on ep_cmd below.
+		 */
+		req = cmd->req;
+
+		/*
 		 * The command isn't submitted to the target core, so we're safe
 		 * to remove the bitmap index from the session tag pool.
 		 */
@@ -1333,6 +1340,8 @@ skip:
 		active_cmd->tmr_rsp = RC_OVERLAPPED_TAG;
 		usbg_aborted_task(&active_cmd->se_cmd);
 
+		usb_ep_queue(fu->ep_cmd, req, GFP_ATOMIC);
+
 		/* Send the response after the transfer is aborted. */
 		return;
 	}


