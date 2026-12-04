Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386707;
	b=ZVwdxVOmKjkdWVFJWH56xHj+Mcp+Up4cpVDi1idJHrG7KETe82R7COtzU+HOePS6WYE8
	 hf8kF5hPE7d2lKBHoJMetkY3BQ73jQq24cyVFCOPxKjVt4ocnN4V+YO22aFxc+mu3z4La
	 oo1d0dTCMI32iDBcZvh4MHfUnQZVXrMD54jGDUN/mUpuzbJzh/8sCZtuhT1BdkgsVmr4g
	 EHFWqCF8ZVinyipucYVNiqsQDT1+57cu5a0AMeGgeWCf0UoJT7gdRNqYhhIDS4rKjoVE5
	 DDbe5QeCFEq+b5ftkzDTnHzOS2GF4/gqsJSjIKFvZlhx9PwvzgarF7n8g0VF4NB88xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386707;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DxBqkhUsnF8MLUCpqOc36OMPWltRo1ldDJtIa9+Rnlk=;
	b=IvWOvlcw8uiJMYo8oMWpUIaqEBiEU3wwjfAhbRnGldzFWvUOKozs/BNE6EE4QYxPTo7J
	 08DHgPGpfKMjFmYdOtfCiB6dX07U6qnLnE5J5MFTx2vr6auxfZuRBvDPe5geUshGQib+D
	 MHha7VV0dAACQmeO+DmESm0P3itbw6ZMcoyviyJPTs+GsYh1KoYsJdafWMl3b+heSXzOx
	 tZZ+B5o6tWd6xogI26Fabz3ZS/jBhtKLYx1OW2tC2BbAfhAsQmfkFI+I/zAuaBku3Ry5f
	 ptO2ONU6QK0XSUo8994RuqT+yFoR4hab5yHr9LDjzQGfb/QEpVQbCmwslTzS9iyGJVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=A0ppJi4W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42ACC606A322;
	Fri,  4 Dec 2026 12:18:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=A0ppJi4W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5B4A1F000CE;
	Fri,  4 Dec 2026 12:18:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386707;
	bh=DxBqkhUsnF8MLUCpqOc36OMPWltRo1ldDJtIa9+Rnlk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=A0ppJi4W8Q45/Duk4m691iKKnTgiNzcgAU0Z5yTM4zWZcRnfRG0MVJSFbKzPEziwz
	 jYddr5FHDp1IYTcrkmSk8uphFYvgWKvWPivqe3MAXVBRFoSNy+vgzXvezbnONNwLwW
	 E6uOhEDEiR3XMDc+nX36qAo+EV8d7HdJdx05MZdM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>
Subject: [PATCH 6.6 1080/1167] s390/appldata: Fix error handling in appldata_generic_handler()
Date: Fri,  4 Dec 2026 19:08:27 +0900
Message-ID: <20261204100730.322618496@linuxfoundation.org>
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
@@ -320,21 +320,25 @@ appldata_generic_handler(struct ctl_tabl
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


