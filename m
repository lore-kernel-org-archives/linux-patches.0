Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439079;
	b=l9i8uH/9kHbZ7WnLYX9/ketvpVvbSj5xgiAfBnMv23/malYhNo52eFq4yTN+jkbA6IIn
	 Wk87OiM6AnZGxmyWOGx5yoBsXt8ZOkvy95wiQ4tZrEPGnpNbJtzF+nhTSueMOCQVEBJWq
	 kSi2lLds9upWwQzkXeeMnkJMaqdw46AfCKyMwluhZYM1EPScPxMU2HNeneH8riX/RBQL0
	 d2TXPqCwpunRgzvPeK6XKJIoBJPmks65OI12nmmAc3U156JOilF8DEegX2Duob7eDqE5A
	 XKK7Rm5s1vgXg/KZ9HIbCHm99CgkoydyCJTP0ajFRDyFsqPTJcrN8Oa3Y+eSisG6ddQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439079;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4tQTfr0HtcsFeYIXvJet+krQZRUjOSJvAcokEIw/s5o=;
	b=wXbaSYJvMhiJ/KolRTua1Ce1ihedgOIJkLfjd1y14/1kWyXkSJy9TCcsw3of/yI3BxB/
	 gLuWqhVr0Wl+LrFbZ/JcnKnD/8K2WoXNmYP4qldEHRvAlWbujriUGHPCdOQ0WpB/mwlLM
	 ksqREPZHwipWs3YUX7KSsckAJpn2Afv7NiYmlz7k/IngLocPcXQgB9EZD8JazX8W47u3q
	 D1Hqi9xlkn9D5icNYVWSb20f+Fl/I7AL2IdFM32ScXnD3YigcufzVpfwE5dxwrWnoMB1g
	 pBksXOqZgxxDtTOVESTsq5Nf8hwkaQrOM+1PFc7npTmFKjq01zjb3SrU+HwCepV9mbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=REEU8AOm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AA55606A31D;
	Wed, 16 Dec 2026 16:37:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=REEU8AOm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B3531F00936;
	Wed, 16 Dec 2026 16:37:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439078;
	bh=4tQTfr0HtcsFeYIXvJet+krQZRUjOSJvAcokEIw/s5o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=REEU8AOmTI8wUXZZKg8SFypEZHj3aUv+2cdp7WrPqpYRyuOsf3JsMvA0xzPcPU6mV
	 I0sJ7YSunin9kf5eNPWovqn72NNLSJY9f+C/chGxgZ/mKZevftWsYGncLYf6Slz4ON
	 Qi7YoscASlVtcp4Wp4zzmFuGJoCni/yuhHU9m2cs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	Suyuan Wang <stevewong@hust.edu.cn>,
	Luigi Santivetti <luigi.santivetti@imgtec.com>,
	Alessio Belle <alessio.belle@imgtec.com>
Subject: [PATCH 6.18 571/986] drm/imagination: Destroy the common FW object when HWRT data setup fails
Date: Wed, 16 Dec 2026 15:47:10 +0100
Message-ID: <20261216145342.598057219@linuxfoundation.org>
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
 


