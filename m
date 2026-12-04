Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381152;
	b=Jj7Bpz4bDlAK41jt97eej+laowDW9s3A7datarVXFnOmmWKGt6qUCD1S+lJA3nfPNgJk
	 Xj2iMUTNI3R8LjTfM9PjT7PHS0aLlDtndnmbW/0F73BLY6XyHPt6hi38fesh4wz+7frLe
	 zIFA4CzP/hnsUQv/Eu/GQiNdWckR0XsuTSDSVwzouIrBjwxZ1w5wbvVECI3oCjHMfu+Ti
	 vY6Twz/srmfLU65wFcH2mQ5qPg0cg3HIYxQsKxCdlHKlFEQfgE+UaWP6yIoXai/eY1YKn
	 lSkDBEHP/Vbu7HUUOFclQNDZKPVrxGWTppnZIkwSGXrl1vdm4T/oFOibqo0VtD7jJTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381152;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=e6Pfm9oKG8ShfcDLD37aDUwoLJUcyXlMepiIDJ0Eqfs=;
	b=nfeSVNtsAAWNQD/VurBjjGZu6+WjR/qYOsLZdfhTuy5jWYYJ9iAbJqL2aCtBSWurKZ2u
	 EiDQbghsJHqGdadhQFVhAaJIbxk+Eq5dWLRuiNp/OQ0OgrSOhS/kZxwPeNjv08LrYW1L1
	 0Qlte26gb0tDURwh4pOLUAzEat/fkDk86EjNkEcPBilDu/JIH6YooWEbdFO4bpjMLqVkl
	 Xjb91sR7/ZyDfKRJF6GEL5eya6nub6vI+JaExw56ZvwdSoxv4425DbRqmBHeBIGdmMyng
	 iQF03UisScd01JHeRI6r7q01CNNGXay7nmQchCMa2R7Qq6Jocz4hUoJi9zLJx59eoyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GslCBD9n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 346EA606A32D;
	Fri,  4 Dec 2026 10:45:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GslCBD9n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1F841F000CE;
	Fri,  4 Dec 2026 10:45:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381152;
	bh=e6Pfm9oKG8ShfcDLD37aDUwoLJUcyXlMepiIDJ0Eqfs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GslCBD9naSDskB+df5myvU1W2GK/KnjPJTwHLS472cSZDh9drrW1QQ/xpPHqsmxTs
	 1OJUUOdNt+jqF/EtFvz7yYf3fVec94mYDvJ+gO37j+8yCSbIW9MiA0uIj+u8WhkRWz
	 DQ/h9jyvOqkk+247JkGDtqjeLXiH37cBx0DJUNSc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>
Subject: [PATCH 7.3 582/742] s390/appldata: Fix error handling in appldata_generic_handler()
Date: Fri,  4 Dec 2026 19:07:26 +0900
Message-ID: <20261204100650.591862259@linuxfoundation.org>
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

From: Gerald Schaefer <gerald.schaefer@linux.ibm.com>

commit 0f01f3156f260a5fbce3b4017e1f1ff93cb29465 upstream.

appldata_generic_handler() always returns 0 after starting or stopping
monitor recording.

So "echo {0,1} > /proc/sys/appldata/{os,mem,net_sum}" returns success even
when DIAG 0xDC failed. A failed start would keep ops->active as 0, so
reading the sysctl later would correctly reflect this.

A failed stop would falsely set ops->active to 0 and decrement module
refcount. This would allow the data gathering module to be removed, and
the data buffer to be freed, while z/VM monitor service is still collecting
data from that buffer.

Fix this by returning -EIO when appldata_diag() failed, and only set
ops->active to 0 and decrement module refcount when it succeeded on stop
path.

Cc: stable@vger.kernel.org
Signed-off-by: Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Reviewed-by: Heiko Carstens <hca@linux.ibm.com>
Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
Signed-off-by: Alexander Gordeev <agordeev@linux.ibm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/s390/appldata/appldata_base.c |   12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

--- a/arch/s390/appldata/appldata_base.c
+++ b/arch/s390/appldata/appldata_base.c
@@ -318,21 +318,25 @@ appldata_generic_handler(const struct ct
 			pr_err("Starting the data collection for %s "
 			       "failed with rc=%d\n", ops->name, rc);
 			module_put(ops->owner);
+			rc = -EIO;
 		} else
 			ops->active = 1;
 	} else if (!active && (ops->active == 1)) {
-		ops->active = 0;
 		rc = appldata_diag(ops->record_nr, APPLDATA_STOP_REC,
 				(unsigned long) ops->data, ops->size,
 				ops->mod_lvl);
-		if (rc != 0)
+		if (rc != 0) {
 			pr_err("Stopping the data collection for %s "
 			       "failed with rc=%d\n", ops->name, rc);
-		module_put(ops->owner);
+			rc = -EIO;
+		} else {
+			ops->active = 0;
+			module_put(ops->owner);
+		}
 	}
 	mutex_unlock(&appldata_ops_mutex);
 	module_put(ops->owner);
-	return 0;
+	return rc;
 }
 
 /*************************** /proc stuff <END> *******************************/


