Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383961;
	b=CqFLOoiA43Kz2+lDd7sTJBHwT3YT9usWXcLEHRzUWUdxSo/arg90mzjoNwugQ+eZo0DR
	 FNdOTBpzrfJxE9+wk+dd8CbNMLLKktr/4YjghE0nsh93aLSW3OTYFY26NDE5Pwny6YaXX
	 scNA31p+5VEWWxuDMl+4ePNPYq51cZDMBB/9ELUoIxIJO1Wl6jwWAFXORHbuyA9YNWNC6
	 S0SY+EGHIUlADIsGESBVHUYxwZKKP4vCktpSDnqMbKazXY2Jq5tj7oNrJSi6pzukMmtnk
	 QWRndctYhJGgzAdbqEKSDrn31Jj4VVzhIMVzzO6LH1VfpAjzYrnKexTx9i1/3dSvx6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383961;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bTWl/JX3IKLOTlQxGLLNCRlr5hRwCrwNJNx49Pl2YGg=;
	b=IUrJADJYcQnqsqTn3ZgRrCvPddOrRClaepAuXN4vjkEUh4FjZHPfcWIjAsP+f8egSl5w
	 ZW5mplHl47pqV383u3BEsaVv/123ErkPhT9S2RgF/9LWJvFK5iZyqcsJUxXkzRWmAsuEs
	 bAO2pdHntFOU9JMsKvgKS2Sw/Bvc5+/PHYSufgBKc8eEiuK6A9eht2Cu/6ecTRxXF26J8
	 8hJAeEx11Odha2QIUDbmQvIbJoauWgBu0Xehuu+hRX9CjNcF78jMA0Qz9FHJN+wB1f3lc
	 0BvfX+rScfG0mgmciyVKah623fB9Pao+hNRBlxyVCP4aLrmQV1uYR95E9uFSJrFq2Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eA91qtFs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DCF7606A332;
	Fri,  4 Dec 2026 11:32:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eA91qtFs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E38A1F000C2;
	Fri,  4 Dec 2026 11:32:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383960;
	bh=bTWl/JX3IKLOTlQxGLLNCRlr5hRwCrwNJNx49Pl2YGg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eA91qtFsivCOJ9s2S5BVIW8+1ZI0LR6MB1Epsbxnpn18T/BYST9YVPocG64zsLrS7
	 uKkpo2Xc7OOSDd+dFUJKy93mrCChPyeLDFmvjLxQ9EJqVEu9gQfBjrRbEKURydSabg
	 /QCg/nM3rD2FYgMctS87cIWxNoXa/ogKKcQDilr8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>
Subject: [PATCH 6.12 438/555] s390/appldata: Fix error handling in appldata_generic_handler()
Date: Fri,  4 Dec 2026 19:08:01 +0900
Message-ID: <20261204100626.247664465@linuxfoundation.org>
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
@@ -319,21 +319,25 @@ appldata_generic_handler(const struct ct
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


