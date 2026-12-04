Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386714;
	b=K4tyagXiNUr3N42dLnkmHxZn4DH1QQB2HAKPi0acpts3xvDnRI2jGiOZFxHpLsBQP6Bx
	 QKdV3hn2LP1N72V1sKheV977/PeOiiii1/Hg4wI/Hru+XKunE6IAiZyRdTxAaRqLsVx0z
	 ptoxfrSUDRczi+GdDlRrxgjnfxjVgYkkDLnbgVbPprcmXg4Dr5GbnAyKJqkWcbtWS4pAg
	 W06URt98z1Jhh+8F2i4KqYGC07+zPcpCTYkUbz4MMtDdpAXi7QKcs+gtAp8Cx+I2Tfrbp
	 7ymWLAifnfj6LtEbqmUdKFxiO4CKv4lNw9p9PiBaJ7PlMjwHBmGOqAHZdwLA+JQoZ0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386714;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vfEgOPGPVxl6BFN8i51cKbFm9cqzVho6CX5uVfZn1qg=;
	b=LN88h/Ju7VAjTiLoTdWHEsnygLGcP4Y8+YEOEfLyRaVygD4jHg4s9EQXW9tb5K8DJINC
	 0oYTWDYA4MN5nwj/fvKt16bUvW7/rvXNb9ppCInJRs19agNjaCNe++j4h5/g861n8pDpS
	 zQ55V2W0jobIUQUmwZCqZA6AXLvSDdSQmVpv9Hsl5b5+kx5n2qPzEL+5Oqn0wyuE7I3WY
	 FkvY3sDIIjlx+iJc6iJeDbYt/+NgmEObLMa1ttWjuq8ECruA/GP5SL0zTQOWX8I7DhRo3
	 CV2PpKsej6Vtz5QFi18y/FVhv6mPE8cCwhUmz+4JfhfMXZnbdW4ZfT4dvf2IxMx8WOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OEb+72dm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E588606A322;
	Fri,  4 Dec 2026 12:18:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OEb+72dm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C36E1F000CE;
	Fri,  4 Dec 2026 12:18:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386714;
	bh=vfEgOPGPVxl6BFN8i51cKbFm9cqzVho6CX5uVfZn1qg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OEb+72dmmKM3oOUGJ7bn+J/6W1jZRp5WUeQUmncHYy75p+c8tvG9xou3GvNVWGOz2
	 EfCUtXq6ItfYJgrSWvGpy3NfaSayEqce72mJfxkvVT6d9NGRqlQAerylRw2WusO8m3
	 HHjGAQSd+oQEAdahBsqfkTIr8MJypmJddUD2zEEk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shao Mingyin <shao.mingyin@zte.com.cn>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>
Subject: [PATCH 6.6 1083/1167] scsi: rdac: Keep the error status when controller lookup fails
Date: Fri,  4 Dec 2026 19:08:30 +0900
Message-ID: <20261204100730.400874458@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Shao Mingyin <shao.mingyin@zte.com.cn>

commit 46846939d5f33c9333612662c52475f92e753407 upstream.

initialize_controller() records SCSI_DH_RES_TEMP_UNAVAIL when
get_controller() fails, but then overwrites it with SCSI_DH_OK
unconditionally. It therefore reports success with h->ctlr == NULL and
rdac_bus_attach() continues with check_ownership(), which dereferences
h->ctlr:

  BUG: kernel NULL pointer dereference, address: 0000000000000000
  ...
  check_ownership
  rdac_bus_attach

get_controller() only fails when its GFP_ATOMIC allocation fails, so the
crash happens exactly when memory is already scarce.

Only report success after the controller was found and the device was added
to its list.

Fixes: 327825574132 ("scsi_dh_rdac: switch to scsi_execute_req_flags()")
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261026195409354OWEI2b6HO7swSphvv1FOc@zte.com.cn
Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/scsi/device_handler/scsi_dh_rdac.c |    6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

--- a/drivers/scsi/device_handler/scsi_dh_rdac.c
+++ b/drivers/scsi/device_handler/scsi_dh_rdac.c
@@ -450,14 +450,14 @@ static int initialize_controller(struct
 
 		spin_lock(&list_lock);
 		h->ctlr = get_controller(index, array_name, array_id, sdev);
-		if (!h->ctlr)
+		if (!h->ctlr) {
 			err = SCSI_DH_RES_TEMP_UNAVAIL;
-		else {
+		} else {
 			h->sdev = sdev;
 			list_add_rcu(&h->node, &h->ctlr->dh_list);
+			err = SCSI_DH_OK;
 		}
 		spin_unlock(&list_lock);
-		err = SCSI_DH_OK;
 	}
 	return err;
 }


