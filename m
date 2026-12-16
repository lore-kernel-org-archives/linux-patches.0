Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433862;
	b=OhIEoSOlejYJts6SiodAovUtg9gyzJ3IyC+vwkHeTwnF3+3P5JSvWDWqqUy4PAQcvMM/
	 7BMf9am3i0+QVgptTMFMOQPdNA8JK9HeR2bu7K7MhjT5am3mDBAl7YbUClQn+smjVT+My
	 fCcRePq/hvmXnWUlhqiJY7IhVj37hbVRgnbpDOF0r9he5InlNIgMiU7gZIHTHSkWqUCLo
	 gY1yTFN3ao6xr58mEM+sCfziLwHeiMJHC9TltXEt6Rzq1tt/qrbzPBLCJDbTiOS3alUya
	 5bkZuxLmQLm2X2rL85dwznOdNgofUgliXKDf7WiCkktZSnmbgiHWh/HSJlK5DJGawdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433862;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=W2Sw9/PixwVRyCKB33QNIJpF+ra+0a+ew+BJeQJKjvk=;
	b=M74FpJErqVDs6ISgmsuvz+SUvdbHf4ryIKZs9hXpR4xaV8hY6u47/YoTbi/CmgY+Qv9T
	 1pJlA4EmVAXzt+RVcGKOHd5UWdLHEO5VwDA5uRU+ncS5H+e3RK0YmIMNPhiJw3AojD/uG
	 8DTK16R4/TYRMxBQjwlpaEds+ayvQM8/lvRPU41OVnQTSgOuptlm/7qXKxbuzdUSyCVJS
	 KcY2zwnNNlU7i1Whx4L54lhtj+3T56xEyuevIMWd7McrO5bl7mwlhyiiiCE/1gel+qC0K
	 3I9PRlJBip/mnSOhY38LsXD4wvsjtD26DGkaIYAW3dXxZzVE4R6iZOF9mHbze4CkE8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Y2BsIbhQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 270A9606A336;
	Wed, 16 Dec 2026 15:11:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Y2BsIbhQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E93A1F00936;
	Wed, 16 Dec 2026 15:11:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433862;
	bh=W2Sw9/PixwVRyCKB33QNIJpF+ra+0a+ew+BJeQJKjvk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Y2BsIbhQ1DvYQwbUqYnadRnyr1lMhoVTPZt9mVw0BHHwKRoHRynv05gBb7nlfbGg+
	 OuRxUoD+XaIr7s8T0N179JpCQGNiukPxy5StSZhcUbH0p0gf6mHf5ASagEtbH6i70h
	 j/EcVuDRC7Fg91CQDLdvH3S4F4ZZoJEkXAYNdHTM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mallesh Koujalagi <mallesh.koujalagi@intel.com>,
	Riana Tauro <riana.tauro@intel.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0347/1124] drm/xe/ras: Treat non-fatal PCIe errors as recovered
Date: Wed, 16 Dec 2026 15:41:28 +0100
Message-ID: <20261216145351.124618625@linuxfoundation.org>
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

From: Riana Tauro <riana.tauro@intel.com>

[ Upstream commit ffb03b2068bdc3bc11b61b7b3fb2c46735b0e859 ]

On systems lacking RAS capability, only PCIe errors are reported, via
AER, not device errors. Non-fatal PCIe errors reported at the Upstream
Switch Port (USP) have no impact on link or device state, so treat
them as recovered without requiring a secondary bus reset (SBR).

Fixes: 25913a062cd4 ("drm/xe/xe_ras: Add support for uncorrectable core-compute errors")
Reviewed-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
Link: https://patch.msgid.link/20261112060701.3327125-14-riana.tauro@intel.com
Signed-off-by: Riana Tauro <riana.tauro@intel.com>
(cherry picked from commit f416c3899d2a0fe5f05921567164c10e5e36dbde)
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/xe/xe_ras.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
index d98ff9453f609..227730193e5be 100644
--- a/drivers/gpu/drm/xe/xe_ras.c
+++ b/drivers/gpu/drm/xe/xe_ras.c
@@ -386,7 +386,7 @@ enum xe_ras_recovery_action xe_ras_process_errors(struct xe_device *xe)
 	int ret;
 
 	if (!xe->info.has_sysctrl)
-		return XE_RAS_RECOVERY_ACTION_RESET;
+		return XE_RAS_RECOVERY_ACTION_RECOVERED;
 
 	/* Default action */
 	final_action = XE_RAS_RECOVERY_ACTION_RECOVERED;
-- 
2.53.0



