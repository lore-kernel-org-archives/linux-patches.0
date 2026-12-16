Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434994;
	b=dlU/mT5nhwuoIPfjGF7R19MkpdhU1qvjcdRzLJTNc8gwLZoT2Ioo65lutMftCxVzGqQY
	 XbJAAPS9gxheQBV/+fbXaXku/bnhmj2F9M+ygOuVnHPoYtkkrVPmf+eP6hv5g5+O7R97u
	 IG2Z4566Yu81jIZb0z1HHQVlZvS25eqzWeNYRRZAHzo2izvLa4ce6Lpw8bwR53vmGKIhY
	 tu/RtgJwb3TxeZzHJtwHYtTCw6SV1vN/kvljxB1exHftV7RFO9YD6wV6y7/8UMK41KDsV
	 VPxOcZ5Uu56rpemyS90kXtN3yCmhJgYqaAt5S+RJKZ5NTOf50ggNbX1RfnQ6VxWYvhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434994;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7Yy/8GJ2tkpAjjW2Wxd8bUXDZEkiaAF8O5X8h6D6/1I=;
	b=PFSJ/P0nzVt3oyo4lAUtff/BibWSCJzyyqqmmWiu3EWhfVYIG3cpLRLBKGOK48USDazC
	 GrCWMO8BIJL8fN/nxl9gN4A+S00u9VgbxuBxqR5lyZtwvnMnsP8aH5oe55oCMEBExIBfv
	 EFVa4XAH+680IT6e+s9hE+TQMf2WbtwOjOS59Lm3E8yfrajskcEJrIAzEBjJX0wBTzpXP
	 Kmh7xp/cw/9cpCEjtimEeH1cfD4KBSEYdXW44bSBu2FcdmHLP+bZ3DIsDNK35IFlcM63o
	 MaKzoKhItDhgTnC1LNKMNgycuOm6fYpiCr8V246rqykWmKmvx6SOPk681ZTT4gsLf4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eYYgpYah;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D35F9606A320;
	Wed, 16 Dec 2026 15:29:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eYYgpYah
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 348B81F00936;
	Wed, 16 Dec 2026 15:29:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434994;
	bh=7Yy/8GJ2tkpAjjW2Wxd8bUXDZEkiaAF8O5X8h6D6/1I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eYYgpYahLtj4pZPP3oE5AB8CQQMPK7eO0TuZSa2Z0p+hH7NMddvY1dh6hWMlYfHzH
	 JgxPj9dtI8IF9bqEayPrcSo1OXP/bNLSPC+cPPGx/zhOfDbPFcQhcNheee6pXHxDL8
	 HOeg5Ntqhw18NmEB+OobjMR2kRja5VybUo95ZA9U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Laurence Oberman <loberman@redhat.com>,
	Martin Wilck <mwilck@suse.com>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>
Subject: [PATCH 7.3 0543/1124] scsi: scsi_dh_alua: Set handler_data before alua_initialize()
Date: Wed, 16 Dec 2026 15:44:44 +0100
Message-ID: <20261216145356.117735408@linuxfoundation.org>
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
@@ -1250,13 +1250,20 @@ static int alua_bus_attach(struct scsi_d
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


