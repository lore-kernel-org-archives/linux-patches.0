Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441413;
	b=bPe4A8ELls9YPRyzMRtDivfXyJJMiA4126PNFmhKckqRi8aXt4f299hNBernDKqR9Fbd
	 OzLtSENcQtVSQ1JTIcvDvXM2q8F4EU+ggGiJ0xpO70Zt6VqUFkDHnlHcxaNVJhzBz98/v
	 BbwmZqIiI70SOUdrRYla4pB9YI08jlXAN631aYTdrL5lcQLJ5fPyRXd7fvNz/6Z4Idgne
	 8N/5FLzpr1yyTEvx7DaN4rd92mtTraaJLN9HxlG0gEW5SSyoQiXxFvsuxNBn6kwkt80jc
	 d/O0c/CC7vrY+PkAFCLHyGGlPJI8uM4FUscvE1ueOwu3EguLoQ7SdDIOYaOiknw8x9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441413;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ud5bUVdW90odpP5EdjMXqgZgcBwn8iYeX80qevJi9VY=;
	b=XXDtPO+u1S6Hd5xo3/zl3wPK0YeoBUlv81x7nnjRYXPWF5TpYuBNuVee3ZabRNVRlmuz
	 W3KpbQMaZVZsNgN8Gaig3e8I+xUE0icDR0x05gq7iGd2upWe04+71B4q601/n80uNxZ/X
	 TuZuWDBSL93oaesCb8qPx5uuhtqoumMvWmPDGhAjE3+AbdZyPeCN9aF0RlMwnDw+9Taac
	 kt4FS4tj+OpaFnrIkta/r67CLNF/Qszw8g00fCFFBuk1vjHNf69gxSVwIxn+XuLI+0vBN
	 aG4P0B8GZEpMOvHyDhaHtgwPYHPg0Y0HqQsxS+xPcSEqgiJqfpk8ABzWI8Jn+OO1k2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1FeX+QFZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 153FB606A31D;
	Wed, 16 Dec 2026 17:16:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1FeX+QFZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 545B71F00936;
	Wed, 16 Dec 2026 17:16:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441412;
	bh=Ud5bUVdW90odpP5EdjMXqgZgcBwn8iYeX80qevJi9VY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1FeX+QFZAid3vzBJUIm0Wa7PDLF3iQVleZlCkeaDe9JFhuBWe0nV1LXWv16nwLmcz
	 AesNkCXXwu3BQQ1aoJnZksiP0QFhPMr6qoZ3RM/b7zhI0PNRm+2HtFPtsHwliPfyPB
	 uKtoPQ+2pwhiZo4dyWIrbzYYwc8qMgrly1IGRCPU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Laurence Oberman <loberman@redhat.com>,
	Martin Wilck <mwilck@suse.com>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>
Subject: [PATCH 6.12 414/747] scsi: scsi_dh_alua: Set handler_data before alua_initialize()
Date: Wed, 16 Dec 2026 15:48:04 +0100
Message-ID: <20261216145317.202432925@linuxfoundation.org>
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

From: Laurence Oberman <loberman@redhat.com>

commit a410375a249c4f9e1eb3d7f2c864d3f4ef4b8365 upstream.

Since commit 50759b881e1d ("scsi: device_handler: alua: Call
scsi_device_put() from non-atomic context"), alua_rtpg_queue() only queues
an RTPG when sdev->handler_data points at an alua_dh_data whose port group
matches:

	struct alua_dh_data *h = sdev->handler_data;
	...
	if (h && rcu_dereference(h->pg) == pg) {

However alua_bus_attach() only assigns sdev->handler_data after
alua_initialize() returns, and alua_initialize() -> alua_check_vpd() is
where the initial RTPG is queued. At that point handler_data is still NULL,
so the initial RTPG is silently dropped: no RTPG is sent, nothing is
logged, and sdev->access_state keeps its zeroed default of active/optimized
for every path.

With dm-multipath this goes unnoticed, as pg_init calls scsi_dh_activate()
once the map is loaded, which queues an RTPG after handler_data is set, and
multipathd's alua prioritizer issues its own RTPG from userspace. Anything
relying on sdev->access_state without a subsequent activate (sysfs
access_state/preferred_path, native SCSI multipath path selection) sees
every path as active/optimized until a Unit Attention or rescan triggers an
RTPG.

Seen on an HP P2000 G3 FC array (implicit ALUA, two port groups, four paths
per LUN) with dm-multipath not in use: sg_rtpg reports port group 0
active/non-optimized and port group 1 active/optimized, but
/sys/class/scsi_device/H:C:T:L/device/access_state reads active/optimized
on all four paths after boot, and no "alua: port group XX state ..."
message is logged. Writing "activate" to dh_state sends the RTPG and
corrects access_state.

Kernels without commit 50759b881e1d queue the attach-time RTPG
unconditionally and are not affected.

Fix by assigning sdev->handler_data before calling alua_initialize(), and
clearing it again on failure. sdev->handler is only set once
scsi_dh_handler_attach() sees ->attach() succeed, so no handler callback
can observe the partially initialised alua_dh_data. On the failure paths of
alua_initialize(), h has not been added to a port group and no RTPG has
been queued, so freeing it is unchanged.

Fixes: 50759b881e1d ("scsi: device_handler: alua: Call scsi_device_put() from non-atomic context")
Cc: stable@vger.kernel.org
Signed-off-by: Laurence Oberman <loberman@redhat.com>
Reviewed-by: Martin Wilck <mwilck@suse.com>
Link: https://patch.msgid.link/20261109201120.1067815-1-loberman@redhat.com
Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/scsi/device_handler/scsi_dh_alua.c |    9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

--- a/drivers/scsi/device_handler/scsi_dh_alua.c
+++ b/drivers/scsi/device_handler/scsi_dh_alua.c
@@ -1249,13 +1249,20 @@ static int alua_bus_attach(struct scsi_d
 	INIT_LIST_HEAD(&h->node);
 
 	mutex_init(&h->init_mutex);
+	/*
+	 * alua_rtpg_queue() only queues an RTPG when sdev->handler_data
+	 * points at this alua_dh_data, so set it before alua_initialize()
+	 * otherwise the initial RTPG issued from alua_check_vpd() is
+	 * silently dropped and sdev->access_state is never populated.
+	 */
+	sdev->handler_data = h;
 	err = alua_initialize(sdev, h);
 	if (err != SCSI_DH_OK && err != SCSI_DH_DEV_OFFLINED)
 		goto failed;
 
-	sdev->handler_data = h;
 	return SCSI_DH_OK;
 failed:
+	sdev->handler_data = NULL;
 	kfree(h);
 	return err;
 }


