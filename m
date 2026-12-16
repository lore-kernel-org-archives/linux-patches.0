Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440963;
	b=ux2U+L3KordT55+9Iv7LI264d1BThHenGrJH6kk2BrQekP/NpEnKz6bfClC1WqLbSgaA
	 EBTN80FTEGx+QlDET1bmpTRmM2A/UbTUHp7VhEaT+i1z1dAWR5gheO5tWGdxwzv98Bgf2
	 Uf8MN130BHWyE3YP5IAElR0chiBAwMo0YDznO9ktb/Gdt9fpdZsyMRb3nMLdQqOril6lj
	 g6+zA7snChBAgZvZ51O5FksbvXXpZfnEKzYp/R3xCxDkdmbU1G4bBTP6MwCF+ES8WDvSC
	 kASrsgmD899plA6fuXefEJ4Dkwe1QULYd4jA6ds5j/uxvDo1u0R9WdyalSzpdxRDOqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440963;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=52M/VcuBVuJ95vvADbEJHGSO87UzoyIiNBAMYC5PmT0=;
	b=ym/usecpeQtp+sa7w31bU5VMFIXz9D6YokxvAo7X/FY6+mUdqob4hUmSZGQJp7kA7wXD
	 DhQcjItIC7Vtojiol0CoY0hNDm89XljyNRrZ3j5HrQzfxwSiLaqF3+wBKonrEKnyN2LdW
	 gHwNv82EVh2RbQQk85L9ukwCgGeF9J3HfKg+xbNFFkoIZdXwc8uIwujpjX2vahKUxAnf3
	 Zqi2GwmInol1ZUxySE3q9DqHFdZJaKVWOUtMXM7hfOBNylHQhvwhAGlKyvDZ9YAt2/Gbu
	 dY3aYnbQa2mXjutuiPqxfTFgvQsuxHHkSRd2e4q3OINFzFLSZfBbaIuoK1J5C0zf5+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EUPutmwt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E32EB606A32C;
	Wed, 16 Dec 2026 17:09:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EUPutmwt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 406E91F00936;
	Wed, 16 Dec 2026 17:09:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440962;
	bh=52M/VcuBVuJ95vvADbEJHGSO87UzoyIiNBAMYC5PmT0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EUPutmwtsNKLzqJZxSJBxu+skqzADo9ZNTHcn7CZuitvnw8niMGGnfNw2UX62cfDj
	 Rr5ggKZWYSCbemXgOkQZUhYTQ6LCl+DQonZSe5/I4itrOpDA3dTO52f2LZYVjwZqRu
	 Yy1q2TfYlJ5PsEu7eArZbIIwaBXvFG0Afx83FgbQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Youssef Samir <youssef.abdulrahman@oss.qualcomm.com>,
	Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 254/747] accel/qaic: Harden checks in BO execute and wait IOCTLs
Date: Wed, 16 Dec 2026 15:45:24 +0100
Message-ID: <20261216145312.723715967@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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
index f9c00302aff86..ba23cecb8ee60 100644
--- a/drivers/accel/qaic/qaic_data.c
+++ b/drivers/accel/qaic/qaic_data.c
@@ -1228,6 +1228,11 @@ static int send_bo_list_to_device(struct qaic_device *qdev, struct drm_file *fil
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
@@ -1742,6 +1747,17 @@ int qaic_wait_bo_ioctl(struct drm_device *dev, void *data, struct drm_file *file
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



