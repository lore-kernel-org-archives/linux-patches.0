Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439143;
	b=dUZEMOlGTRs7xjitWmcgdPHGqg0799CtUP1/xiYeutPerpTrJs4ZKmZoA6xH+phqgveu
	 xX77qG3MHs21ls1ugaUsrPJEKwjsUomj1rPAMf6oP57oVvaGYZ+8ZzlusAydwQXe3jbBy
	 z99gZ+UC309u7uTnLgs3tEbzyAsB3CPdsJrh2RZ8shjWdiIWX+qT/QI/kPjOssvYzu1dS
	 vJC9Hs8xRxzIp2z5lUq9b33GQWIZY+YwbNrIcaYtdyulBLRXEF25pLxForcJMzI1ZfaSX
	 J+BXCOWo5zz1x3uEkh1gXHGI/sYhI4qWXviDK+n6l7nHfZF+bGnRxNhfDKemp7fsTOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439143;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GENjhkq3envWknzJBxOeHfikBgr0UlPZjWnKmIMwHLw=;
	b=n39FzXeTqORUxDslz6pvK8u3zI+SshgAMM28IkTuR//8gQYvGZ5804LXfn3dgecsPLEy
	 7zJFV/MnOlQt3mOyKLONOZAZlmH/CicO489/xwIklxd29m8PRQItpoU+fIH5ETS/aEM6q
	 q5JPAogMWZ1ot9Wfj+uawsyi98PtMSvaWLFh/tgYWlPLjHikoEjqkcF0zr4CKWkZRDL7D
	 4JMq7niWldJPPGpE9r4b3RT2/b4IzJ/29q8LnMmtg0TqJ6MFLplxT3o1aaNq3Pnh4QHa8
	 RzOFGYLboz7MUJWZNTmohsxcjyyVeLVOI8HIvaUGLoeu2k64qDC1WzsuBwx/yYWWL5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=r4Yy72iW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D02F8606A339;
	Wed, 16 Dec 2026 16:39:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=r4Yy72iW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F30B1F01562;
	Wed, 16 Dec 2026 16:39:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439143;
	bh=GENjhkq3envWknzJBxOeHfikBgr0UlPZjWnKmIMwHLw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=r4Yy72iWtE9OZFuS5TagijajVd80ypC0Yv+9kLW5Gf/1HnintE4k5i++lz/m0KNAb
	 thHSIXNDBtCZYHjZpjJ3ldFuXwF5+QqyzkvVy4hd7Lnd80AvFNPwJXCs6SN3dO4tyA
	 yO+dJ+OlpOmOnm/WPIpt71sY+LkgR6GWqWIcpbu8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jonathan Kim <jonathan.kim@amd.com>,
	Jesse Zhang <Jesse.Zhang@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 6.18 556/986] drm/amdkfd: return the memory violation data to the debugger
Date: Wed, 16 Dec 2026 15:46:55 +0100
Message-ID: <20261216145342.258507983@linuxfoundation.org>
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

From: Jesse Zhang <Jesse.Zhang@amd.com>

commit 57737b8f4dd23ead54a09f68c079d8ea0eed79f3 upstream.

kfd_dbg_ev_raise() saves the memory exception data of a GPU VM fault for a
debugger subscribed to EC_DEVICE_MEMORY_VIOLATION, but never sets
vm_fault_exc_data_size. QUERY_EXCEPTION_INFO copies that many bytes, so the
debugger always gets 0 bytes and no fault address.

With a process debugging itself and a KFD SDMA queue writing to an
unmapped VA:

  amdgpu 0000:03:00.0: [gfxhub] page fault (src_id:0 ring:40 vmid:8 pasid:63)
  amdgpu 0000:03:00.0:   in page starting at address 0x0000000060200000 from client 10
  amdgpu 0000:03:00.0: 	 Faulty UTCL2 client ID: SDMA0 (0xd)
  memory violation info: 0 bytes, va 0x0 gpu_id 0, fault at 0x60200000

With the size set:

  memory violation info: 32 bytes, va 0x60200000 gpu_id 51573, fault at 0x60200000

The data is also only freed by a query clearing the exception, free it with
the process device as well.

Fixes: 2b36de971d25 ("drm/amdkfd: add debug query exception info operation")
Reviewed-by: Jonathan Kim <jonathan.kim@amd.com>
Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 3b700b69373af4ee79179c4035e22030951e3d13)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdkfd/kfd_debug.c   |    4 +++-
 drivers/gpu/drm/amd/amdkfd/kfd_process.c |    1 +
 2 files changed, 4 insertions(+), 1 deletion(-)

--- a/drivers/gpu/drm/amd/amdkfd/kfd_debug.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_debug.c
@@ -143,7 +143,9 @@ bool kfd_dbg_ev_raise(uint64_t event_mas
 							exception_data,
 							exception_data_size,
 							GFP_KERNEL);
-					if (!pdd->vm_fault_exc_data)
+					if (pdd->vm_fault_exc_data)
+						pdd->vm_fault_exc_data_size = exception_data_size;
+					else
 						pr_debug("Failed to allocate exception data memory");
 				} else {
 					pr_debug("Debugger exception data not saved\n");
--- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
@@ -1091,6 +1091,7 @@ static void kfd_process_destroy_pdds(str
 		atomic_dec(&pdd->dev->kfd->kfd_processes_count);
 		mutex_destroy(&pdd->doorbell_mutex);
 
+		kfree(pdd->vm_fault_exc_data);
 		kfree(pdd);
 		p->pdds[i] = NULL;
 	}


