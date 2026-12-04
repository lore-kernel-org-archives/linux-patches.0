Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381159;
	b=qJOUvFc1+ZRbsKgAlguuEua54kjPvcF5dar4dk3bo1SK6SHq+kx0FyC8lGKr+1kL/Xqx
	 0R7PGhedLfB4ZAuz4MvpCAd7X9lz6ZGGty7JqgK5FUXkRQyUd+NN5z1Fx9qZVuWELtP36
	 WLsbos6azeESCMoVUqkIhfnRDs4QCoUZRbsmJzxBBf53TLz7Qq9TZd9Vggp0axWN+f1XA
	 sUfxnNoGLYthUADHqRUzKv1U8OS9HYXqeSG7HdffI6KCpBb0Sralpx78ZzRP8yQQ2UTR/
	 xw1qTJmetcFXdVuMyhHRRtRGppKSXQRqLqGMu6ieCHFIAjKPs61sa/1M+P4Qb+Wno6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381159;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mDymv0bx9+6qFW2yaGF9MGvG3iWcq0B+2AR2JOWztpc=;
	b=KLM+Hk8w/VVp42kU90sF40zcRAN+6j2WcEh0sP1loahI8FK66JfoSbYM/u90RZXmiOKW
	 H+R+kUG4RtVcKzw0XUx+LPz1Mfr/kb0hFtzEjoX/b3MaFH1kUZHo8XKQCjhQ9yg7opP0V
	 uz/96e5sKkfd5eoSzD4I9awkxPOh+9+mql9IgGJh4r7We6vSAWicgbRApFqVZPxSkF++5
	 5DQsvaH+84YbsmGKIKbSRYoa8xKTV9yz5fZ9IpoyN/RjzC4G6FDc5j5XVuzUstXj2W2EF
	 mKyuRh4v6QLytPIC+dwP7b51IoSDGm1/qHA/V/nzi4LS8m5bFpNvsboJZVSjRqEUP8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EPfdRY1J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EE0C606A32D;
	Fri,  4 Dec 2026 10:45:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EPfdRY1J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 81FA21F000C2;
	Fri,  4 Dec 2026 10:45:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381158;
	bh=mDymv0bx9+6qFW2yaGF9MGvG3iWcq0B+2AR2JOWztpc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EPfdRY1JK9O0Otflw+m/hYTnYElB7dmqkpX/tQnOHgz3AL/AT/WjMkPX1GzNpfh+C
	 cVkPCCFsYctpZIM3DXvMePgwNSBq898CleAMK76Y4iM8tAxLVe01f04SK/eEhfzd0m
	 oc2soDIWyfhcfs1DTS0UgXQ5PDg/Xh9GgLNh85LE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shao Mingyin <shao.mingyin@zte.com.cn>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>
Subject: [PATCH 7.3 585/742] scsi: rdac: Keep the error status when controller lookup fails
Date: Fri,  4 Dec 2026 19:07:29 +0900
Message-ID: <20261204100650.670211364@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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


