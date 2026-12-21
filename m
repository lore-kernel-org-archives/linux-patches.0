Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869800;
	b=hCLIvMZMk871cZUdv53XtWZc6Vc/FnDdi5WieVzeDITPOeij4yoUbnUrJx4ptDtfJBH9
	 Y8zOlr9kqtP7/+tpjafrIPLQWU+lRFCEhxRlap2whvcJsh3jimcXwBEn/9qQWqoAHoEBE
	 rqex54Z2gOOugOraVPRFdWgdzbZAxPnPrWzPCd2ntCu2nHhZll+DeeAb1kWe++usYPxc5
	 q4kGGTjI2jjdi0VhLF5qrMsLuNi6HMPGsRrEBnUmedclOP+hZMyzM/lvbh5uFq41/9Okf
	 vA80u15CQIas+ZErEpxKyurI1z0FmiOfGn5TjOh7kWQTo/1Az7xfRdrOSLeOoG8RAqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869800;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3kwf3X5ffLjyKerpPDnzu/VF/JZ5A+awCSWA+GZAy7w=;
	b=1HrvI3ZM3mk3uc5Ka3w2MUbczooSpnHdfOR04hzcfsGT8AH7hNQDKCKnkzqZN4W181bw
	 nyVcbJg/wdrOrnWhljqzvoYqj1aoDeWubva8qx7eZiz/0aIgmGddA/sh4/d6Em2TdMT5w
	 pAJc318byksg0wvILssbGZ3f4pfSQ/Yu0IYtQlTWUmT0EjhgpBJoaUCciF3tTb+XL9hvV
	 gt7iAsSa993hFmKRDYM4p7AjhLJ060qBmrGxYW4kWrenVlXn5yNsVYQy41h8EY/exuDhs
	 MAKRnJ461eSz92hl8e8f76NFxw9K6tCoRR9APVhozaBYUf1grsZ4VEDPErOZUo3W8Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zOwKJVU0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DEB9606A334;
	Mon, 21 Dec 2026 16:16:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zOwKJVU0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D846B1F000D9;
	Mon, 21 Dec 2026 16:16:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869800;
	bh=3kwf3X5ffLjyKerpPDnzu/VF/JZ5A+awCSWA+GZAy7w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zOwKJVU07YF0UFE2aBjxbvCrptZg+sycpylO3S4Addn3zRkaYJpAthD0f0VnUSiju
	 lCpmJA/ccwCMvcB9/Dr/oRmdbv+AWSkoOzlE2JaYMt2p2GzLCBkb+ENoodFtDnnrex
	 D9DIrFM5ARPu5jBr2Y2fXN0l/gJqakJPbnKnetIs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ray Wu <ray.wu@amd.com>,
	Tom Chung <chiahsuan.chung@amd.com>,
	Ivan Lipski <ivan.lipski@amd.com>,
	Dan Wheeler <daniel.wheeler@amd.com>,
	Alex Hung <alex.hung@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 6.18 182/336] drm/amd/display: Bound the DMCUB tracebuffer debugfs by its window
Date: Mon, 21 Dec 2026 16:52:03 +0100
Message-ID: <20261221155107.566566640@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Tom Chung <chiahsuan.chung@amd.com>

commit 5b788a0410e599a54d4b0a85bbb88be68a072fa6 upstream.

[why]
dmub_tracebuffer_show() computes the ring size as
(tbuf_size - sizeof(header)) / sizeof(entry), with tbuf_size taken
from the firmware metadata and no lower bound. Without metadata
tbuf_size is 0, since the NULL fallback never fires, so the
subtraction wraps and the loop reads past the 64 KiB window. A size
between the header and one entry divides by zero.

[how]
Use the window size, narrowed to the firmware's size when there is
metadata, and show nothing when the buffer cannot hold the header and
one entry.

Found by CodeQL (CERT-C INT30-C and INT31-C).

Fixes: 60ec1b5633af ("drm/amd/display: Add DMUB tracebuffer debugfs")
Fixes: 5a498172c8d0 ("drm/amd/display: Make DMCUB tracebuffer debugfs chronological")
Cc: Ray Wu <ray.wu@amd.com>
Signed-off-by: Tom Chung <chiahsuan.chung@amd.com>
Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>
Tested-by: Dan Wheeler <daniel.wheeler@amd.com>
Reviewed-by: Alex Hung <alex.hung@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 3d4d8c70e75a815038416af17054ba89bb266cc9)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c |    9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c
@@ -915,8 +915,13 @@ static int dmub_tracebuffer_show(struct
 	if (adev->dm.dmub_srv)
 		fw_meta_info = &adev->dm.dmub_srv->meta_info;
 
-	tbuf_size = fw_meta_info ? fw_meta_info->trace_buffer_size :
-				   DMUB_TRACE_BUFFER_SIZE;
+	tbuf_size = fb_info->fb[DMUB_WINDOW_5_TRACEBUFF].size;
+	if (fw_meta_info && fw_meta_info->trace_buffer_size)
+		tbuf_size = min(tbuf_size, fw_meta_info->trace_buffer_size);
+	if (tbuf_size < sizeof(struct dmub_debugfs_trace_header) +
+			sizeof(struct dmub_debugfs_trace_entry))
+		return 0;
+
 	max_entries = (tbuf_size - sizeof(struct dmub_debugfs_trace_header)) /
 		      sizeof(struct dmub_debugfs_trace_entry);
 


