Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435360;
	b=pkXUb6a6ONHBTcuAYxsFOMG6WVxmmlyL3erFgZ4NxdXOxezmLtvYYZQ/OtNrbGw1YFmE
	 H8T0WUjfX1ph82elsdW8fPzk0OnFxzSbpyCuf1Lz9hRd/3qz3a6++NRuSGGm7GjtWYlRL
	 9RLwnhndIIMasrEHMhavNtBcSRlIvhr+ugGI4iaIvddHhQYt5WSHq0+x7No4Yqd5YlH0N
	 22neM7lwbBJ22eYvJkl2J8RFxzw/W1o1EImq3yJH6/OMxXBsQr/exZXBJCCejJKuppzhO
	 tEzOTi8K3v4WxDOyexAtLv8tHQsEEJbBr1oGMzY8/Cam1CMSSpu3bz+ZRQwMrQKCEFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435360;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OyDIi0N/5UsvMRfM90KG/4CmfD8Ij/PeQScpr23iYd8=;
	b=1fIQQaS2vZ6AxZj73IOZYS1QLmEW22to6TqFXod88npw82N7LM+0VcN9l4c2IoeH2pAO
	 NfGqEt09uCt4CaZ2ZxYzkl+hCC9N/g4Y+LCxHZy68Ib/QSraqYLFpnXJYZubMCpyzuiJo
	 +LO5v8J6YAqQBezHdlnXGlYW7b/3g2YM5UfrquPoy+VEiMhk3AyePgbmuCbzYeEUG0EmD
	 vQd96I1byYCfWQFiECobauBDb1gKsJ0VkMLMyB9RFJThlG0wheBq/qY5g6Uu9mBnXkLDw
	 icBWgTOlFhe1lxjolNG/sINxLR19e7GCPDAyPGA/277Z4FpTwx85sicBteD7loZsnOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=myENugte;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E76E606A31D;
	Wed, 16 Dec 2026 15:36:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=myENugte
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75FFB1F00936;
	Wed, 16 Dec 2026 15:35:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435360;
	bh=OyDIi0N/5UsvMRfM90KG/4CmfD8Ij/PeQScpr23iYd8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=myENugte1DUBVDTw4E1yI5IYXb45qKcBhjclfsD+ImPMxOG+96etwc4Y0XKw8UXwz
	 LtpFGssJ3tilfWaXPAJ6OUMTJHEVzCu7AC2TRhUWYgjpva5E6bx4HAtgoSnJgzm/1A
	 x9gVsen7vUCJYXT3DKVMfghyreItdL/IkIk7PO/k=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	Suyuan Wang <stevewong@hust.edu.cn>,
	Luigi Santivetti <luigi.santivetti@imgtec.com>,
	Alessio Belle <alessio.belle@imgtec.com>
Subject: [PATCH 7.3 0673/1124] drm/imagination: Destroy the common FW object when HWRT data setup fails
Date: Wed, 16 Dec 2026 15:46:54 +0100
Message-ID: <20261216145359.568823736@linuxfoundation.org>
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

From: Suyuan Wang <stevewong@hust.edu.cn>

commit 804817b9b4fba26c12fb8eb4edad4d4b99a2d848 upstream.

If hwrt_data_init_fw_structure() fails in pvr_hwrt_dataset_create(),
the error path frees the per-data FW structures and then jumps straight
to err_fini_kernel_structure, skipping hwrt_fini_common_fw_structure().
The common FW object created just before is never destroyed, and its
init callback data is the hwrt that is then freed:

	err = pvr_fw_object_create(pvr_dev, ...,
				   hwrtdata_common_init, hwrt,
				   &hwrt->common_fw_obj);

Besides leaking the object, this leaves it on the device's FW object
list, so a later pvr_fw_hard_reset() calls hwrtdata_common_init() with
the freed hwrt, and pvr_fw_fini() warns that the list is not empty.

Destroy the common FW object on that path, in the same order as
pvr_hwrt_dataset_release().

Found with a static analysis tool and checked by hand.

Fixes: f1f55ed3ffe4 ("drm/imagination: Fixed oops when misusing ioctl CREATE_HWRT_DATASET")
Cc: stable@vger.kernel.org
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
Reviewed-by: Luigi Santivetti <luigi.santivetti@imgtec.com>
Link: https://patch.msgid.link/20261121-pvr-hwrt-common-v2-1-9f53bdf954de@gmail.com
Signed-off-by: Alessio Belle <alessio.belle@imgtec.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/imagination/pvr_hwrt.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/drivers/gpu/drm/imagination/pvr_hwrt.c
+++ b/drivers/gpu/drm/imagination/pvr_hwrt.c
@@ -487,6 +487,8 @@ err_fini_data_structures:
 	while (--i >= 0)
 		hwrt_data_fini_fw_structure(hwrt, i);
 
+	hwrt_fini_common_fw_structure(hwrt);
+
 err_fini_kernel_structure:
 	hwrt_fini_kernel_structure(hwrt);
 


