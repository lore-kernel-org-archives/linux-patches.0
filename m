Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868898;
	b=HsSsi5xOY2pZvrr4MqFoNAxu94u2dEyA78BR5+ACR68+rv7imiehiyDZh9aSfKRdKPtF
	 e6HKGBdLUelkd+bAWld5+DGSLcNXzPiB+cZ7wyOMmfPFle2uzFdIK5VQ/xee3nXKqC56b
	 +oG6eX0CdnGwfQWLct+S5nF7nDYCyODfUCJs6czKV7xmGp1B3htoC48midQQ4NFkr+u3I
	 54MrGOSXRn3fAl6Jg9shvfxV/IAq48jmbsSZ3v20sreoTGizoQRaM3NDliX6ZntSRpQzI
	 ZeYrSuvbdrvTcNg7m3xwScuUXe8cbjgphldz0f3GJ18LaWK1p+WiOLe6T61F7JSmASg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868898;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kpshQosClIsIH9EcyawSYvX4N/H54zfgg9v95b9ze/E=;
	b=OvhhMgGN3MC+fw59L1SdcdBbV9BlTv0ivdYYGyZrdGU2oKUkTLocxLOtnNBSfl2Ani+o
	 cQ2J7chyLlbTVpsolJct5EWOsBpCP6LzUTxT3me1MX8XNmfASs/kL7/RXx6nGewVcNOs5
	 wG0DvsIc0wZ3UaAsedFFP4iQzwnAzo0+Em8uR2gzpK8YUlSwnPxfPjz0A5I7f6TyMEBNN
	 Qkr+qvHnFv+mPKoDnQppJOciEbp+UoYrJ71VobgGtXUKrTtWQylvLGokcZHDRE7QfZdyE
	 Oftr54+CpqZKyrs3isc3A7gUdnB6NpDc4gLZ+Y8W+V+jMAKkOy41WYWnQtDuA98YRsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="u39J/+B4";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF73C606A31A;
	Mon, 21 Dec 2026 16:01:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=u39J/+B4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 252CE1F000D9;
	Mon, 21 Dec 2026 16:01:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868898;
	bh=kpshQosClIsIH9EcyawSYvX4N/H54zfgg9v95b9ze/E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=u39J/+B4MnwBDYslETRrUWdv3OUg9Su1hn3AeoGWdWPVe5SeTkclu9WPA1xsoLVi2
	 esGgFiSpQAitdKmq70twb0aDHAhlYudX0l5OW8aM3BVo4UoIbdo5LBqQCW13wt66vC
	 h1BnSzBrZTZlFoUayGNVnfbEYH7tTYnNSnZWSnQ0=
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
Subject: [PATCH 7.3 182/359] drm/amd/display: Bound the DMCUB tracebuffer debugfs by its window
Date: Mon, 21 Dec 2026 16:51:22 +0100
Message-ID: <20261221155110.302366831@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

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
@@ -921,8 +921,13 @@ static int dmub_tracebuffer_show(struct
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
 


