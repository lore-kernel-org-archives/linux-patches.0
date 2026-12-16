Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435248;
	b=XY4/t4w9dAYC+qYeq3sV7glqHx6a6RPdverBMYSiylAqIaVDxgiepBTg2YNTSxnWv2dm
	 dldZ1BKHECpTdzMpb13zjdKJzekiuMdVZWdMj+unpbmuwHDLmJds1vZJbp0w86dx71Epb
	 QGd57EBJnhP0EN9tgZ8vCuZMSs9n159HrnSzBbxsHwU1yictseoHUlmoSrdD4+k/UqdOx
	 9lnLgeDR9XNtm4ncloQrirzty7JDtVcEA95MimStPm7+XZ+iH05HyxOttGsqS+kAlvqwU
	 wYyKEq+eARiUyDl2imWFBpEoEOoLmBIlcvkLEymkNXcgrZLGWgDUAtzGsph6R3QGO1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435248;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=i29ihZxf0LvfcElv4L3WUENQ40THPStgmkXwQ0866FI=;
	b=UwbbGOaaj02uXkQoJwzHoKwBsGT+hDJleyvMK5QLgQApUihDjIHhQ82Kn+ddMaAho9hq
	 ML84G9RGnidqTIESNlBAvxIImgK30z6eWGtWP+LVgChI/HClz7u1vZVaVA7CJgkVg7oec
	 m+hBFfUEWrF7+ozjWWwXcjdr++Dqofpexv/EGa6wqnmELWe4HGJ8YUTJW6Ucs/QZIYtgP
	 LhqZPPNVY4nCCFTPzSWjKPyMLvs9dMwLRCyWNlKj5G+WnO7VHgU6L4BD7vhEEVkDvC2GX
	 N8c5FplwjYFu0XFO8wIlw9pWUDjsKjdQVJ14ROeQYj8oorn6xsb4058lSgLBprjm6tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iO4hkQa8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAA4C606A32C;
	Wed, 16 Dec 2026 15:34:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iO4hkQa8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C8341F01565;
	Wed, 16 Dec 2026 15:34:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435248;
	bh=i29ihZxf0LvfcElv4L3WUENQ40THPStgmkXwQ0866FI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iO4hkQa8yEsOaLkgy8UjPJLCNMEVRtxsYj6VPAYXjzK5uPXWpNTZA66W0/ArwjPHn
	 IlM4Ovw8x7A7xl6cVxB0on1a5ePHt+1lnzYDi2RAwK6uBg/Vt95ghUFIK4JRnTCKmh
	 2wF8xTUfNRQ2vpzidoTrgO9fpk/vWN6vGRjJcYZI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Prike Liang <Prike.Liang@amd.com>,
	Shaoyun Liu <shaoyun.liu@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 7.3 0615/1124] drm/amdgpu/mes: keep the RS64 context slot bitmaps across MES re-init
Date: Wed, 16 Dec 2026 15:45:56 +0100
Message-ID: <20261216145358.023341157@linuxfoundation.org>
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

From: Prike Liang <Prike.Liang@amd.com>

commit e28daba76453f5e2180f557c7211d25c269a489f upstream.

mes_v11_0_hw_init() queries the MES context array sizes on every
hardware init, including after a GPU reset or a resume, and
amdgpu_mes_rs64mem_setup_bitmaps() then allocates new, empty process
and gang context slot bitmaps. The old bitmaps leak, and with them the
record of which slots live processes and queues still hold, so the next
allocation can hand out a slot that is in use, and two processes or
queues end up sharing a MES context.

Keep the existing bitmaps when MES is re-initialized. The array sizes
come from the firmware and don't change.

Fixes: 4ae2e536c643 ("drm/amdgpu/mes11: get MES process/gang contex size")
Signed-off-by: Prike Liang <Prike.Liang@amd.com>
Acked-by: Shaoyun Liu <shaoyun.liu@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit ef985c229d415b250ffdeed05d15c6e98c07e06f)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c |    4 ++++
 1 file changed, 4 insertions(+)

--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c
@@ -991,6 +991,10 @@ int amdgpu_mes_rs64mem_setup_bitmaps(str
 	if (!mes->use_rs64mem || !mes->ctx_array_size_cpu_ptr)
 		return 0;
 
+	/* Keep the slots live processes and queues hold across MES re-init. */
+	if (mes->proc_ctx_bitmap && mes->gang_ctx_bitmap)
+		return 0;
+
 	/*
 	 * MES FW wrote the sizes to the GPU buffer:
 	 *   ctx_array_size_cpu_ptr[0] = proc_ctx_array_size (N)


