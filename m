Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435415;
	b=Kocc7AYdRXLwe+ycySG4uCL2QnhYIMd8AybIs/VzuARS1c/8kNnUSyGIiFsgeLxgBLWq
	 Um5HhSp0pjb81/cO+wkYJGOan4BrZvmQXtMH1gCgBdEmsl9zqja9TFRMcuISuE4wqmMdG
	 QpuZHvDuKqwtTKb/7hgBckaHZit7P4GM8HQ5gSyXoJqd4VfoAEjd3GD4r5zGSliZDKdVh
	 R/yZ6sONIo6d7j3cpUjCWEAdswdyq2+jUYmO5roAkr4uztsKCr0mQ7Qq2yPjyBfJf3IIx
	 Qyr9VAMQp3HVXZXEHUiLx22GSfK0Y9FtxWYRCxeN8Oea+FfMog+u+WtcShMdRDds8YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435415;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=6M/yxDEgVecdzCiKPyAYLCbzFW87DFaxJ1TDMtpByPA=;
	b=ob0uNbepXU+vAW6L4LT5Lp7Iwx262s1PT4SAWxKM9MRH97izBcQXYdsGlejT+q40GJHc
	 EdmZqwbQLvnLs0QPm7HVs+oBPpCn0gYdotpsLid9qMhK4oU/85xuetBlMbnLmkDU4sKUK
	 PpHiBtL57PCI5rp2zB56Uq1hbq4WLkp8ePrCzGcyAtZOy88BAjtfUpX28RLi1cNMPjfwn
	 pSpguS11jiw9Nt/OqD4aZoVQpCysGnUS9seiXUlLlqTkY/OCVAIB89ieyXkdjYLC7trX5
	 maUljcbryIOKot3Cla8ZRuh9l1odk/0xHHXrlLGq4O3o3lNbDMweuzOWKK5Qw7z4+9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QXwQjafb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77893606A320;
	Wed, 16 Dec 2026 15:36:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QXwQjafb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C807B1F00936;
	Wed, 16 Dec 2026 15:36:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435415;
	bh=6M/yxDEgVecdzCiKPyAYLCbzFW87DFaxJ1TDMtpByPA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QXwQjafbOe4I7Rzp2kpeH1Z798Jd7O9qA/y1W03DHLu1clXA1wrtKpHAUoWtvy+9h
	 Magp4WaIH95yhULNgFuHOEUQrBkxW7j6jeamlkiORUceCRoxfqc9p+5Il7O3P4y4Jm
	 matw8qy1G4iLBOIsxHLRdJS2BNyQKIMJAgX5N2BA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Matthew Auld <matthew.auld@intel.com>,
	Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Subject: [PATCH 7.3 0691/1124] drm/xe/vf: Free preempt fences on rebind worker retry
Date: Wed, 16 Dec 2026 15:47:12 +0100
Message-ID: <20261216145400.060773236@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Thomas Hellström <thomas.hellstrom@linux.intel.com>

commit f892fb26089efa82fcd278cd3a92e8f2dc493a48 upstream.

When preempt_rebind_work_func() hits -EAGAIN after
alloc_preempt_fences(), the SR-IOV VF migration path requeues the worker
and returns without freeing the local preempt_fences list or emitting
trace_xe_vm_rebind_worker_exit().

Free preempt_fences and emit the exit tracepoint before returning.

Fixes: 1faeeea056ab ("drm/xe/vf: Avoid indefinite blocking in preempt rebind worker for VFs supporting migration")
Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: <stable@vger.kernel.org> # v6.19+
Signed-off-by: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Signed-off-by: Matthew Auld <matthew.auld@intel.com>
Reviewed-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Link: https://patch.msgid.link/20261120-userptr-repin-v2-2-65e1f6e582ef@intel.com
(cherry picked from commit af4fac89140065e86d7ab0aad5d3e1bf949c0252)
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/xe/xe_vm.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/drivers/gpu/drm/xe/xe_vm.c
+++ b/drivers/gpu/drm/xe/xe_vm.c
@@ -616,7 +616,9 @@ out_unlock_outer:
 		if (IS_SRIOV_VF(vm->xe) &&
 		    xe_sriov_vf_migration_supported(vm->xe)) {
 			up_write(&vm->lock);
+			free_preempt_fences(&preempt_fences);
 			xe_vm_queue_rebind_worker(vm);
+			trace_xe_vm_rebind_worker_exit(vm);
 			return;
 		}
 


