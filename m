Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389510;
	b=dU45FRAaivBAHeBUxdL7SKXGrYwufdaAqGpqkjjTOvbvH8Nd7i/CFlnWCjvKByAr9wdW
	 hijjHxrBnstH2tYx5Ib6ZPYD2Ifqb5EaG3kVlPqwifKGFnI+0iEdNKPagwMMC+FUQX+Zq
	 wG14jyaj2rYY4MoPakVPhti0x6UlAtf77xcqTr72TSUWhTdlA4lAI8pWxYoPCfpq3kmiz
	 eCW+fBaipYZk4Parl5P20/WUQxTdP2JVUetTAMA9YezSlKvwwScCMx/sEyuSNApblhtv9
	 wHxDr+p29AyJV6nso8m/GHEpAgpGSkOKEeS0DF1RlWAr6I+gypSgnJHLHoIodg6fDnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389510;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+sttRo7Ktw2syf1fKi1XrWMqAX3notRgYvO+9CWeiFs=;
	b=5MH2pHEM5fBdhyH1aZbVNeB5V7d/CBYq2SqjMfwvWmZCAyPbkbIXH4/qUdjgQzp0bEcI
	 cU/iEoTPLTEiUC6EWIr3tyO5Ga4WmV6UP7R0t1J/D5SSyT0opST6wSmBi0kGk9/xOskh9
	 4bLmodvfMFIunuVT8Imq6psVQjmasPzRBoZHWRxDl4MAkuhiDGRcwIWNYWFmT0TUqymbI
	 9GR+b7TtyabQPzaBGT+AjZyXXuUaHdvCOWwmYlz9yTpH+e2se887w2qBiacExRZd+F88V
	 8BvCu/8dLVab/abBy3wCPNX7vl2Sz2lQYj5KhKka6AzlSCIOs6pSbawfe3hsaY88NWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KoZBqt+X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07CC8606A32C;
	Fri,  4 Dec 2026 13:05:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KoZBqt+X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD8011F000C2;
	Fri,  4 Dec 2026 13:05:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389509;
	bh=+sttRo7Ktw2syf1fKi1XrWMqAX3notRgYvO+9CWeiFs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KoZBqt+XahqcNJpR5f4u9vpO7kB9fA+h51suVNFhgUZO6Ca7rKWAB21cXDJhLLaNW
	 k3N7RnDvjh5n0GuWI5h7v70Sc2BrlCW+QFdWamYiTaja+C7iTcJ363VAIXi/ejm2t6
	 Bi9g0SJ+wsRKr9USvuS+y+JQz6vg+0HNjevfKOHY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>
Subject: [PATCH 6.1 0978/1059] s390/appldata: Fix error handling in appldata_generic_handler()
Date: Fri,  4 Dec 2026 19:08:29 +0900
Message-ID: <20261204100709.341196762@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
@@ -330,21 +330,25 @@ appldata_generic_handler(struct ctl_tabl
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


