Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435593;
	b=J24/FWuHDrcWiVYXELYv6hmqhe7Kf90XN4fzXtG855iqxyPOkKLbJ6Dx17xwntHpjrw0
	 Tf3DXlv2J4jV3mgr2fpc3ovfxJwm9fzPkt0D/0apAb7c0tnwBXTZlEsxu1NR3sAxuP7jI
	 wHyYDLMrWkYW2zfYktjkDhvvcbtvJUuwyTZLw60SAJhxpUzhNeH9H1Ee3mFTgNLDQ6e7Q
	 xSHsCRUqrctKgbfaie6kwYcy04ke3qhodmSs1nXxaDUD14WNT6LTcTZCBlxE3ozAmyoT1
	 NLRflVyTjp1ykh6k7g2LQfB2WWr+q0Vu1rpuyEjTevDeloIuPZwMbYtUxXwEUb8akGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435593;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EW7SLSbgdzDeWpZMnAwX3/+mOM/vj7pFbeklTXEj13Y=;
	b=DsYn0Ln0vWPbsNZ82EgywO8j/BuN694SAmj8X2dv5kUDC8ritNKTRjpNyNhlXFo9Fd1D
	 1iFECQyAPTx7VNL9vulq+LuJstky/Fv1wCOEGfoW2oNot4DKOKPfiAx6Kj6F+AoWJEQ7H
	 bFwCfTwKNowz3hZCKHCgZCfQnRR3NxUu+D0GuPFn08MniMkA4n49QpNPodI5EhJtQ2t8i
	 HnMCgfUOCJE5bjAMVu+IxcLO4WrWZAaPq4c20nNqRTlORUy7qMbxa793thkpaDN11jaqa
	 GKcL6JvzqgDpk4XvasSg04rWxKALeLGqUFM0bBb578fyxJuFbWUMPQF4gOXe6HxeLZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WMkyxp+n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 857CB606A322;
	Wed, 16 Dec 2026 15:39:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WMkyxp+n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D86861F00936;
	Wed, 16 Dec 2026 15:39:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435593;
	bh=EW7SLSbgdzDeWpZMnAwX3/+mOM/vj7pFbeklTXEj13Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WMkyxp+n4mnNYyRJ5QP7gT19n29M4lH7jqp9SmOCzqBJDwCIkUQT43zR+xVSFeA5d
	 XKa7rr/UNWkS++01+Co8feA17eDg6VwuHeyDOwN3D1nnTmDuGWiBjgC8fgVD1pOZvr
	 WZon3bKqirUEEgZTpHv+kL9CV54G8SJxqrSSF/o0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Yehyeong Lee <yhlee@isslab.korea.ac.kr>
Subject: [PATCH 7.3 0738/1124] usb: gadget: f_tcm: put the overlapped commands request back on ep_cmd
Date: Wed, 16 Dec 2026 15:47:59 +0100
Message-ID: <20261216145401.270611767@linuxfoundation.org>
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


