Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438178;
	b=Ttjd3YHSTY7IweXFi4v1A27SikJm6APS5fFbwy7T1+NK+J/z1XImpHWvhbVnbJUvtdvx
	 MpF8L/cnvUHqqOYysEsEm0pZTfVoUUaIPH07D1XCsdVuuALisBiK3v+EEVv2vNNi/0zAj
	 AVIxItuzcp3VtkMIAHSr85NnYM8GziXcWC7ufnmCY9FSPwQ49xJIcoU2OnQL9ajNkdpu2
	 TiS3+0qL8P2/V1oXJ9nnS2w0p7TwkgrPmBGXm5JoCLsZ/UgSC4tJw/Kea/8ETpG0Z3QiQ
	 QWb1ES7CM+2S1fQCtcDwu1P2e4DDR2spespSAseWGnFHtDFTVlrPW/qZumCDfgoi2Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438178;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c0ffCz9QF8XPEyuG3dGxqaJDw8RDWGlEkjISqN/02MU=;
	b=jtvLSwejLOaFjBzAumNk2dBJwLCofKCA6xK8Pv96Lj8iWpptA8BnrEeZKs338luRspnN
	 uBWYyjj2p3RJ9uPKwVS/rCUIK0UvZ5C9H1epje+l/O5uZlOoOhWhMDkV4qJrqUU8vBa4j
	 uW+i4MLYqjcpnAdWjM9Yu2WJPQI+sM6VBn+mPG6+6MsJMLg5OtHPmgb6tiQNNyNAKwgEx
	 bIWgoroUNMiEY2BOeVulX6qvmNXswGoFgdNOyeUwCGMlAtEG44iPX3WSHZmYNqgQRpQhX
	 9WNs6LdtbF4nMR1z2A/9hr0Imavs2N1R77G5eP6UdK+NW3dDx1+bnBe5Jbt6xvGUSzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PNje1Le1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63E51606A320;
	Wed, 16 Dec 2026 16:22:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PNje1Le1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E122F1F01562;
	Wed, 16 Dec 2026 16:22:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438178;
	bh=c0ffCz9QF8XPEyuG3dGxqaJDw8RDWGlEkjISqN/02MU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PNje1Le1j6rtI5fssdVw5BhvY7TAeWxTojdmah6zi0lK0VpLKQDcmHpYwk6kUyqGM
	 ic5XxSmtTuzo9q9Cl3qEq9ss+s/VVuJhYIBSmxyhsv8FUrCobn9D3zeTdbIHR2S+wz
	 HRm0AmiaAvneg63dHREijgwEpBoAdehVBDmar4v4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Youssef Samir <youssef.abdulrahman@oss.qualcomm.com>,
	Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 250/986] accel/qaic: Harden checks in BO execute and wait IOCTLs
Date: Wed, 16 Dec 2026 15:41:49 +0100
Message-ID: <20261216145335.398822895@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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
index ebb2bab7a4c2b..de8cb4bc158a8 100644
--- a/drivers/accel/qaic/qaic_data.c
+++ b/drivers/accel/qaic/qaic_data.c
@@ -1227,6 +1227,11 @@ static int send_bo_list_to_device(struct qaic_device *qdev, struct drm_file *fil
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
@@ -1741,6 +1746,17 @@ int qaic_wait_bo_ioctl(struct drm_device *dev, void *data, struct drm_file *file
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



