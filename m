Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868931;
	b=StP5W4bdQMNbZJzdUTqASD2kSnx4na0PWB0H7dZiIz02EKffXWxJJhDavykBI/g8ssdn
	 PdMAnYsS1FHAJDfgQlG11/dOP0wvt5SihAzHOnC05EayOFYHYsrKlnjy2yQ45p8IQcq4R
	 2Z9bQyIwGbE95yF5ZBtzmCjZM6s8XEyY6yOMHFERN9KAk1rjh5KcvwqL5WDF+MCP2ltdB
	 vjV37SQgGgPKHlRaf1mPJTaMujj9rYEsPbdKlvF8ypGT+6TBNN2H4hXSYl8Z0NPvbdmqm
	 CzfPhipyHHLSA1OulMj29qsxgwH6TlBU6dArPxacUhtuGrpCmcTCL5c4VyqQKkgJjvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868931;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=9ADw7c2kx9wp/QC2+k41gWXRtUVEtfWWkmlyme9rNJg=;
	b=O84ekzO6/ijTBG0H16+7ZSr5lkLfXNBdMdBIXr4EC5HBm+WsNbGN6tFsEpFPBx1cwked
	 juTJlIv9QW2fDBJQW+QwSjzHa6gg37NyKRPETiJQfuQv5IcVeGcwP04nYeh7nR5n3Lube
	 wGyRbfPYiNm4TODxXx3Rkps/Pj6ILX6Z1ZKgyznLSDn14KwJcahmLSb1KorjEnjn5IaYK
	 hicep6rKDcLKw7L73/l5rxduiqL5xDK2Iv6DAp11a5fl3ttZSnhY/1MniKa/vsuZwvql0
	 7RDbbwbNqNKBzM9x7XWq45trpRUsWwOmAADg/4QtUZTtRpP68fe+1rFyu0TIftx7ABQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="CWhLJ/mr";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8837D606A333;
	Mon, 21 Dec 2026 16:02:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CWhLJ/mr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B05521F000D9;
	Mon, 21 Dec 2026 16:02:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868931;
	bh=9ADw7c2kx9wp/QC2+k41gWXRtUVEtfWWkmlyme9rNJg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CWhLJ/mranIcSrX/pjXLD5mH9nSHxL7UuqDwRzEqj8sY8K6dc5UkIjAFtHLj9hM8H
	 k9KA86Xc8J1EGbIOyK0Hwj6Oy0Q4prWT5ki3mN8Eeth78Iigkx55tMMRmQJXGIGvOg
	 0rqloKeHzxSttqizP0PESwl0Wv8rOhNGlPaHf3nE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko-bot <sashiko-bot@kernel.org>,
	Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 7.3 194/359] drm/amdgpu: use pci_set_master in amdgpu_device_mode1_reset
Date: Mon, 21 Dec 2026 16:51:34 +0100
Message-ID: <20261221155110.579383647@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>

commit d7e6a3ceec26b4acc111947bb8f889096b14f597 upstream.

It's explicitly disabled above but never re-enabled, assuming
that amdgpu_device_load_pci_state would restore it. But if
pci_clear_master was called before entering amdgpu_device_mode1_reset
the saved state won't have the master status.

Reported-by: Sashiko-bot <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/20261029152000.22001-1-pierre-eric.pelloux-prayer@amd.com?part=4
Signed-off-by: Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>
Acked-by: Christian König <christian.koenig@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 51b21678741c2fde75f29b0ac6f349d5827bb2af)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c |    4 ++++
 1 file changed, 4 insertions(+)

--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -5021,6 +5021,10 @@ int amdgpu_device_mode1_reset(struct amd
 	smp_mb();
 
 	amdgpu_device_load_pci_state(adev->pdev);
+
+	/* enable BM back */
+	pci_set_master(adev->pdev);
+
 	ret = amdgpu_psp_wait_for_bootloader(adev);
 	if (ret)
 		goto mode1_reset_failed;


