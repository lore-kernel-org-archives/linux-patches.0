Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435240;
	b=1CbAl/ieWNVeQg7nF1+VHXkcetN9HFp15ajsdSs3lRXj/lnkq/YAAsXeLyqC2fawTxHq
	 PZyIp7YaX//LkoglUi6sLwA2eapZ6XDKF2yZ5OxM8mtnrO09q5uxivyh231fAxmyiLH94
	 eMEt8xhEsueXfUt2FXX2szHmPH1PQO0pyQkJWVtH/zk6ecu2uR8za6VDjB68/uRzp9Ops
	 AC2+9oEIdSGIjsJBNFCkiWEte6asAqEAoB6tvvIJHSF5ueVMhieJeRCRrB1gU1B8q7kT4
	 4CXwriHlMnlogIhujjVGppbZ91slaeWCQjiZIdxf6BEjYeVQ9u9nGi259jRWp+JS68A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435240;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HhliKqO5Wk+YRa1455rJi+707dTUDpx4rks1k5WLNr8=;
	b=lghjgmfRDJyqfs5P75NvXISQfgaeymeh7upSUzgx5NSz2yUeq98rI8T7lsSjHm9+IM3g
	 3XLMPoZjgU6bdDJ/Ah6W6vLvPkVamswaaTnMMlWcq6wQW+vcKfwoQiJddJkNnAS+xGNDf
	 Sfj+qWEkW3RVoD79K5heBrXBoh8d0/DmSGBYlNufJzbD63JNjXDu+g/xcfgmWQ2yH7X4C
	 7Y58wHhtwyuSzI1bpPeuBIDbbzyOVJGj0YI7F0Vuyt38v8j5UJgXijJeP+p7+lKTbs3RF
	 5Sz9PNsMvaqwSMJHtuEvkpxX3ar9DWB8FsEJfm/A20XIxO/VWew2UkVkc637+mvFPQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Dd6xF0Po;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 682A9606A31D;
	Wed, 16 Dec 2026 15:34:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Dd6xF0Po
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABFFD1F00936;
	Wed, 16 Dec 2026 15:33:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435240;
	bh=HhliKqO5Wk+YRa1455rJi+707dTUDpx4rks1k5WLNr8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Dd6xF0Po00y0lkcalRgWZWN2eTTk7i8IfWTVBqAu/t+0QCdwqjzdT7woWX4AfDdyJ
	 /CwbawuU8Of5ykJh0jbY+8WQKjnNq2SfS86jiQbs9fZvfzxSeddnE/brtO/sgA2Kia
	 sFRdIIYP9grhgvjldTPsO+NdFqk9jgXG6uPTJsSc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	chong li <chongli2@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 7.3 0630/1124] drm/amdgpu: post the ASIC after the reset done at init time
Date: Wed, 16 Dec 2026 15:46:11 +0100
Message-ID: <20261216145358.412462033@linuxfoundation.org>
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

From: chong li <chongli2@amd.com>

commit 458fbc43a2631031219794deaf1e7b67669349b4 upstream.

When the driver is reloaded, amdgpu_device_init() resets the ASIC but
does not post it again, because BIOS scratch register 7 still reports
ATOM_S7_ASIC_INIT_COMPLETE after the reset.  psp_sw_init() can then
read the PSP runtime database before the PSP is ready.  SCPM is
detected as disabled and the PPTable upload fails with "Failed to
transfer pptable to SMC!".

how to fix:
Set has_hw_reset after a successful reset on init, so that
amdgpu_device_need_post() returns true and amdgpu_device_asic_init()
is called.  The ASIC init returns only after the PSP is ready, so the
PSP runtime database is valid when it is read.

Signed-off-by: chong li <chongli2@amd.com>
Acked-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 277773a29c7f24dfae124ec68de1bbcd8531d300)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -4072,6 +4072,9 @@ int amdgpu_device_init(struct amdgpu_dev
 				amdgpu_reset_method = AMD_RESET_METHOD_NONE;
 				r = amdgpu_asic_reset(adev);
 				amdgpu_reset_method = tmp;
+				/* Post again so that the PSP is ready before it is used */
+				if (!r)
+					adev->has_hw_reset = true;
 		}
 
 		if (r) {


