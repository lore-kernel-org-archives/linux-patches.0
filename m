Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382586;
	b=GJ1yhRJbh2y7AYpP6k4ydHnezv4tYvgLZROLRZLHYTYNzAIcppaHCtKCxxbS7va5uzgv
	 WbpAtUomTZ1tBDMAWz3slICVmZBS3ILzzOH/i18K5KHYHr+lZrF1sBn5hgfMX/ckrPKe4
	 kvqUr2gRD7Il8nRPdAE7b2XE99XofH2cEGCPZR2295swDwYNhOo0L2+NJ9QbQKlxugV2l
	 JYSOPyr/ZAROH04pN+iLj6h0TXCZNEqECRyyN0URnM6uNu7Dqcyj5UKMX9PfKBWg1qyWX
	 I79k//qBQHCBfXWk5ngG/sViVWY6PKW4+yaVxh/z1sy9COu/R3IGsFFKiKgrrUuBj2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382586;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Mem3Zxe3xy+WC39Ew4382KE3S3QXg1y5df9LFTFH26M=;
	b=UFYO50teALQSG1mnpKfjohgviJnTmUm9+j6V6H4YEdQCH6yGyCHcnfMYj4193RRdg9Km
	 3++upiKqhdeXOYqEddHFHGKKLq7YxsuP5wQnepmbuL5QIZy0aFWTsSfiS8WPa81TwznlK
	 rqzVuxgA5LChxCt4bAvrQRQzMWCVgD73qjugHsy0TGY68fMKJsCY8ZZ1RAW/eXnn5CmSn
	 CvSEzHoK5655fSgcWMBV9yxGKsdmnpQTusskif4TUtwEEPN/wdziCJNaWh98f6j3ypfwV
	 sDMB/fD2z1s+AVV7x0UrZomuYiJ9Li98Y0ApM/9gUW57rnej+JtlzkHyleSMBb4ZUhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=woM8mYH5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E075C606A322;
	Fri,  4 Dec 2026 11:09:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=woM8mYH5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5584A1F000C2;
	Fri,  4 Dec 2026 11:09:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382585;
	bh=Mem3Zxe3xy+WC39Ew4382KE3S3QXg1y5df9LFTFH26M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=woM8mYH5+at17ahMeSYXPf0CJk3jQb7l0/oLfCa9/eI11hNtIJ9vrOQO9/lYW/uW9
	 vSTYlHBH0agmwo3A+G4GPA5Xa46pZUZfgvJDG21L+E9Z11R0pHetvmVPDvhewn7nbQ
	 YJYMCeSytzOnXzlGJvg461OqdRDppNipznpSpoUU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shao Mingyin <shao.mingyin@zte.com.cn>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>
Subject: [PATCH 6.18 517/703] scsi: rdac: Keep the error status when controller lookup fails
Date: Fri,  4 Dec 2026 19:06:56 +0900
Message-ID: <20261204100641.549768079@linuxfoundation.org>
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


