Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433599;
	b=IP+oreI8xrY7fm8c/ICCaA7ccO3ps/AmSh1X94NqZ3zlAkOJ5mCRA3+bgJ94PONKlrMU
	 2x7W7BCmKkdm4XDLn61d+VxgwEP6fHAOpub+ev6+euuXIf6satMEfPMG8xIgguSuhxy1w
	 ig0TacV7X1n310BUL7PVc3Ogk3dwNw8DE3owfwKONOThyXabKCKbQebSLqtyQu9jCHEpw
	 XL9+LbjRq8NKVhkW1UkglA7LMYxSjzSPfBDN8xGekfOXV7/1Ta903ooWdw/bSmqpLov6F
	 m0LLYSYQ4T9MMX3Zu3GVLpBQo6w8pmVpAl9qiLnjAallkSdTszJAneVFFCJ1GR125mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433599;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bRkSgfstxfYeAe15pBRkD/4brbf04udF4rX85keho6Q=;
	b=zAeTdxFAcFbj8su2b+0xB1ymVnPQEtprhYN/gdLljzV9+SPxP6He9xCswxGRxxCcB/11
	 Yojz1pSx9wOTBqKqFDrBqoFqG6pl1SXvXb9Q+9tWdTFf3dMeNWuDy3t2yZVUDNJiHcYN3
	 ZNn71glvU8+4gm4Hjtn1CDwP6qvU63ypoJ+7H/Lyp7X3g7KhHzJoKhttBg7S99lii0X5F
	 USWLrNVLSVDYUcv1fXgJltv39nhkV5vDxHdMB7jUn0dsRpOp3LXScZatq+qnLuVA09rwS
	 6d8VEQKlGw+lIZ+zEArmsieKpyRV0iQEI3KF4OZ4HlzZ8fqO8+SK7WS1DnmMKNQHV5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lxo3q1vO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34C5F606A31D;
	Wed, 16 Dec 2026 15:06:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lxo3q1vO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 878F61F00936;
	Wed, 16 Dec 2026 15:06:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433599;
	bh=bRkSgfstxfYeAe15pBRkD/4brbf04udF4rX85keho6Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lxo3q1vOiQBWQ4+bpQcMouS+LeRL70350+zWw2N3lzVAHjdP9BxqXV1Ffv/L8cBJD
	 hQaLxS+LssHSVSgAevTMSX+ck0DIX90ePCJY4sS/0aVeweimrRkAvdY2TEKiojOj6O
	 SyT+2qfdu2K26eSCbOOqaxa+p98KbQ5OmGoEwlsY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Youssef Samir <youssef.abdulrahman@oss.qualcomm.com>,
	Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0262/1124] accel/qaic: Harden checks in BO execute and wait IOCTLs
Date: Wed, 16 Dec 2026 15:40:03 +0100
Message-ID: <20261216145349.032520638@linuxfoundation.org>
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

From: Youssef Samir <youssef.abdulrahman@oss.qualcomm.com>

[ Upstream commit d48ea86919434695da12d280dccab72b094397e1 ]

send_bo_list_to_device() does not validate if the BOs the user passes
through DRM_QAIC_EXECUTE_BO and DRM_QAIC_PARTIAL_EXECUTE_BO IOCTLs are
attached to the DBC provided. This allows the user to slice and attach
BOs to one DBC, and execute them over another DBC.

The same case applies for qaic_wait_bo_ioctl() as well, as it neither
checks if the BO is sliced, nor if it is attached to the passed DBC.

Fixes: ff13be830333 ("accel/qaic: Add datapath")
Signed-off-by: Youssef Samir <youssef.abdulrahman@oss.qualcomm.com>
Reviewed-by: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
[jhugo: Fix minor typos in commit text]
Signed-off-by: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
Link: https://patch.msgid.link/20261106194434.4062205-1-youssef.abdulrahman@oss.qualcomm.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/accel/qaic/qaic_data.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/accel/qaic/qaic_data.c b/drivers/accel/qaic/qaic_data.c
index ee35e13091b30..be3ceb8c51a09 100644
--- a/drivers/accel/qaic/qaic_data.c
+++ b/drivers/accel/qaic/qaic_data.c
@@ -1256,6 +1256,11 @@ static int send_bo_list_to_device(struct qaic_device *qdev, struct drm_file *fil
 			goto unlock_bo;
 		}
 
+		if (bo->dbc->id != dbc->id) {
+			ret = -EINVAL;
+			goto unlock_bo;
+		}
+
 		if (is_partial && pexec[i].resize > bo->base.size) {
 			ret = -EINVAL;
 			goto unlock_bo;
@@ -1769,6 +1774,17 @@ int qaic_wait_bo_ioctl(struct drm_device *dev, void *data, struct drm_file *file
 	}
 
 	bo = to_qaic_bo(obj);
+
+	if (!bo->sliced) {
+		ret = -EINVAL;
+		goto put_obj;
+	}
+
+	if (bo->dbc->id != dbc->id) {
+		ret = -EINVAL;
+		goto put_obj;
+	}
+
 	timeout = args->timeout ? args->timeout : wait_exec_default_timeout_ms;
 	timeout = msecs_to_jiffies(timeout);
 	ret = wait_for_completion_interruptible_timeout(&bo->xfer_done, timeout);
-- 
2.53.0



