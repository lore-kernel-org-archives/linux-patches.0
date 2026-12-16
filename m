Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441649;
	b=XRC2LUEEo+QxTNvx7pDeHCpI7ZANzkdEOxfJFRsM0HLyu9ypEcnYmpAra6xxSozpQzkE
	 aKLfhSdBeRNkHH8PQfNU5p4/BroVqChzIIv9YYMPnrkChHp6WIl+joVXVMP+mYtCeJZnu
	 2YyJt5cj7gtuP1HP/rpJJDN0LDRq9KOmS+Q/avUZ6lhAw1wa8Xo2QXY3RDznoIKsiYFFj
	 qAaoqvHG3mvK1/UMATgJJPsN0YopaaNioZtPnxrkRulw5O4bdL6qjKXy7cd25wYRXmWUf
	 m89X/msd95uwJCOFUxap4ArYj7/bxSjRpUt0bR4FyiCirsQalisKbNe0xC7Q86XiBkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441649;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9ahTlZC6AhFH2HiJmevo6D6NB+A4cwhwBhtQMfCB8es=;
	b=nBIi8xDAjqUCw6lV8YDyr+0YhlQaVqrcaYFBUPNJnCrn+OXvBeVn1HSpHLXHDfWX0Ktu
	 tvzevmq/PjJRhiRymMmsMJryH8lqKJb90UbaowZUaTmr9td17u+BoOSJpEB9nkXzX/OLi
	 mtGUEYN+DStBoSx4m0YCOPGvPIgAKyI/YNs+PealHdN0uafsCVPqrStdtvvVEplFX8zwp
	 HA3bAqWyi9KshQCavRP48tbqUh3kh3ig4chhKShpMF7/+bQdIJ+eGhBoSep6qXUmbHWdi
	 hmpchcrx0t2xR+7elw7gd52mt7lWihldGBgfydQgb4OtqKBEbsaw+QP0H0qzrNUfP9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eKctRyKj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18A4D606A31D;
	Wed, 16 Dec 2026 17:20:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eKctRyKj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65A0D1F00936;
	Wed, 16 Dec 2026 17:20:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441648;
	bh=9ahTlZC6AhFH2HiJmevo6D6NB+A4cwhwBhtQMfCB8es=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eKctRyKjJuLrXuGQ+XhG3tZSqazA+a2C9CiKUKMJjiWgZAyisvzCFDrM7z1599lfW
	 Ke8gf/mte0yvxFYc4ccmyugSFs7ktyOJlAAmKYE1Cp2Qh+I7rD9oLvufPDEhreWfcL
	 O7wWBisEpmmLrnf9x7++Ywf/jWPumfEFi4uIn8B8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jonathan Kim <jonathan.kim@amd.com>,
	Jesse Zhang <Jesse.Zhang@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 6.12 498/747] drm/amdkfd: return the memory violation data to the debugger
Date: Wed, 16 Dec 2026 15:49:28 +0100
Message-ID: <20261216145319.388770820@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
@@ -1094,6 +1094,7 @@ static void kfd_process_destroy_pdds(str
 		atomic_dec(&pdd->dev->kfd->kfd_processes_count);
 		mutex_destroy(&pdd->doorbell_mutex);
 
+		kfree(pdd->vm_fault_exc_data);
 		kfree(pdd);
 		p->pdds[i] = NULL;
 	}


