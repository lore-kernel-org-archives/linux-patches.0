Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440059;
	b=aGKmF1AcUg8pLK3qluW3R4FF9gOb0V6Q3kJWvN4FgMdR5+EOGvRL66wlMR0jppTjyxYN
	 DSnZA+9ckfPb0l4l7tIIyrgOxv/adTeCcNtGFyPS5TqHuP9+lN73fYypc/PqXAFDQi5S3
	 JOLOka0rmqF/i0mbPN3S0N3XbEXx82HDnj1+9hPyvnzn40JMVnafRsycAJZqXdMYzGgeU
	 EK0JE3OPKgOk9J3YO+Pz541oWitOlJnA16FVu2g4nuS0OGXtX8fpUkvh9nlJhKb0a5k2m
	 Huw0/BL0nVDHue2VxrtNOJpCEfG7PNE9ngtK2VI/ai8DQLHHjkVjwMWER/d5nYC4DGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440059;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FEBL1mDLRjOiAtKfrMZ20Uy+jbj1l952nWDbTh4IDnI=;
	b=k782uqMs7c3a3TMmfOsD5gDGpfmo35VGtexhTNHfkuOM4yzKBIGdDHqmRV7SvzQNkd+S
	 BcPEtxrzPwvB4xtl4lVljWdrokeY/9xg5NFv2WMovOVSHyQDtgpKwE69GQ+h/8g3npBOl
	 CW9F2JEahxo3a9AbBQrt7c/O3PzCaq+QmO7Csj5yxqt4rGT5hEKkAz1G9+tmWbjJlJuF6
	 6zF9tKQoKeiSzVHrsaSGKruokYCpWVpFljCX4rt0h33HFnQYvMumRXl3Y53f+JFoDhfRC
	 F+8GQi6A0qppn424Hq2d/B6MRn+iRfZ/tCnvB+7cW6KZN4/fhtTxej3YkN6d7ehTkLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xxB0M23r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E7AE606A31D;
	Wed, 16 Dec 2026 16:54:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xxB0M23r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 828651F00936;
	Wed, 16 Dec 2026 16:54:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440059;
	bh=FEBL1mDLRjOiAtKfrMZ20Uy+jbj1l952nWDbTh4IDnI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xxB0M23ryckJBxUJSbbf+NyF+YzWMrg47KCM3PMSAAZktuoBP6QK/6oNRYfc31QeU
	 wnHqqrZLmK7+TunY+KRiqIp9RV6cx3j08O0p+sBuz8mJCqhheNllS+rfSQAf/gILLn
	 xfQs9Fph2bEmOqpUO6LiKir1rN51ybKtrq8QGLFQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhu Lingshan <lingshan.zhu@amd.com>,
	Felix Kuehling <felix.kuehling@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 917/986] amdkfd: enlarge the hashtable of kfd_process
Date: Wed, 16 Dec 2026 15:52:56 +0100
Message-ID: <20261216145350.955906890@linuxfoundation.org>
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

From: Zhu Lingshan <lingshan.zhu@amd.com>

[ Upstream commit 5ba69099b66cc6dd63a3035c825c875871e88089 ]

This commit enlarges the hashtable size of
kfd_process to 256, because of the multiple
contexts feature allowing each application
create multiple kfd_processes

Signed-off-by: Zhu Lingshan <lingshan.zhu@amd.com>
Reviewed-by: Felix Kuehling <felix.kuehling@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Stable-dep-of: 389ce3e5088d ("drm/amdkfd: fix use-after-free in create_process() error path")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
@@ -1033,7 +1033,7 @@ struct kfd_process {
 	bool gpu_page_fault;
 };
 
-#define KFD_PROCESS_TABLE_SIZE 5 /* bits: 32 entries */
+#define KFD_PROCESS_TABLE_SIZE 8 /* bits: 256 entries */
 extern DECLARE_HASHTABLE(kfd_processes_table, KFD_PROCESS_TABLE_SIZE);
 extern struct srcu_struct kfd_processes_srcu;
 


