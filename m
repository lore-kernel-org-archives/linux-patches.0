Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383969;
	b=mqkAg16+Ka/HtlxyUh1GbUbd0Ol51Foi9rcwobXlOa4IsDYDIWHhduT9qcmA+4mFpkka
	 wifGF5TAkBprHMPUkY8XTBzv6C/UJ/3YVw3dj1zf49lNajtq8Xv+jcykULbqTMBWGw1/+
	 kC2XlME+xXkn+xOguKW/HSqUWZ7Tf0y5RSHXVW48IRg8jTJVoPPd3CKr3GGU5Ec2QunuC
	 BlTFlxPmn9ozxZ770ax55glP7vOv37IXOS4lD6ron46FVrpDaRYrpGOgPfjpt4aECjbHe
	 5ecfjTjhBjU47P3+eNbY22oFsFm9QiR4zmOkF1VB2bkCIpM4/hVn11kC12x+I2EOV8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383969;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qROAUYdFzjcmo0rMEIXpe3zYajETDCFBRKouFj4ufoo=;
	b=uXEc/J8CXtXJ7QuO6FC3GESJgs7+3DwmdiAuaqYKZ4tx0X6bDHrVvYtMN7NSn5lpoM5u
	 hyodugrowcb771iOE4XCT38egIfB0JRRWvwjorKAjl47UDP5Z3JITy4qdNaWsOf1RSdYz
	 VULw5DHv/u+cfp4VQY8y/a91iQBwZQ8W7fUmkUfsYDxbtlEfNqsxytfAtbtxTqfzBxMrq
	 Fz4O3lAYWQeyV8HQG6wI5T21YkzKkNagy0cnmFtehhtbrl83K/X+zS+DTup7axAVjx8Gz
	 OREGscOk8Y/+cBdQwWmECOHbM0zmBreS49xlW3w5pci7UC7dQWud6lYAMIinjLpFfdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kKLSbtEj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4280606A336;
	Fri,  4 Dec 2026 11:32:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kKLSbtEj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E44471F000C2;
	Fri,  4 Dec 2026 11:32:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383968;
	bh=qROAUYdFzjcmo0rMEIXpe3zYajETDCFBRKouFj4ufoo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kKLSbtEjHfPs1Rnkcf5MwMV0gsFFXUm24lstcsCqwGQhLTsh9Sct5qrfMHut8Lmly
	 ObkqM6D5y0zSqwtQ838XQVvgqnApYPKtB7qGDT3pmJFlGRjHUZzkjLwMK9hgQ6MI5U
	 NZxrdlKADEeXKA01385pbz4MJ+drQCuV0K7SkT8E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shao Mingyin <shao.mingyin@zte.com.cn>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>
Subject: [PATCH 6.12 441/555] scsi: rdac: Keep the error status when controller lookup fails
Date: Fri,  4 Dec 2026 19:08:04 +0900
Message-ID: <20261204100626.359442325@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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


