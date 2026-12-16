Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435301;
	b=M0cy+IbO17KV0LWNXVzC5eEjiAi00Minxz6MB5FWuXWGEczW42Lp+Di2YtaIOdIEkR/g
	 gX3apHWQAhScqe8LDvkvh9dmdn+0h216v5jyxJBiAdjG9m3ELixqQzN1Cj57coA1OUkWj
	 GXDReqNtSQ22/of4acxT5tPmS8SQnq7N3fT87yM8NpHcsjkxRcRbMgokZlJNmlvaCbule
	 tNb0ld6XB3M1fVIPZWdaUL1WvFN/JO5LuEZncH17lTNbrZ+FnDNjsY0E6FZfoMS5rUooM
	 j2MMomGHpYpzzBrkD7JX7cAGHTQF6DsChkk13JNK/tL46bE4sNbJg6qk7KFKqEx4fQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435301;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MgAsk3v9ixyV3dI+qOGJa5++3yOivJUbbBrRXvm762w=;
	b=AKOsN5UbFrMx+UM19e2gi1eE0lnwDNzgmUvhe4t+XK/RiscH6p6876OPrLPjrjMztSK1
	 f+Z50o5zqnFr5e5dDMoJ0gVWKar9cJAV9kBw8qWAMgaBj8EfzNDvHYcUVPu5IOplRyPhm
	 Yb9esGvEhw6zEHRVpGQLHjJyBRhqcM4oYaRpHx0w8qzwn1icmWbxGHmHM8flOqGJyfzNK
	 1WscFCkHb8BgkaWOcmVT8gEkq5XO1LRvpZNtf4NCP95Oz3Lj/2+b9Hc+CQKJDXIjv2HVf
	 v0FsuuwHrLDzNCNuiC8rvr19u5u+wJxxJaufzSbtuVD59k8WjS+pBFu3ic1Yk6lL36Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mLuYgK9N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2CE0606A31D;
	Wed, 16 Dec 2026 15:35:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mLuYgK9N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 332C21F00936;
	Wed, 16 Dec 2026 15:35:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435301;
	bh=MgAsk3v9ixyV3dI+qOGJa5++3yOivJUbbBrRXvm762w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mLuYgK9NwOGIlM7bJrzngx1XUVzMao5ZCQSnC8lP7zO3XKeTx/jU6q9fYJVlAY209
	 K9uOfrnCS54bulfdbWhtmVI+/OufCMe65BaEIQmebpCZpt3kXH/Ngeowr109Cw8p7o
	 4GZOR5dfGDWxWWcvzLCTVIOjtMpefSwCClcGf4TI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jonathan Kim <jonathan.kim@amd.com>,
	Jesse Zhang <Jesse.Zhang@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 7.3 0650/1124] drm/amdkfd: return the memory violation data to the debugger
Date: Wed, 16 Dec 2026 15:46:31 +0100
Message-ID: <20261216145358.937502439@linuxfoundation.org>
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
@@ -1234,6 +1234,7 @@ static void kfd_process_destroy_pdds(str
 		atomic_dec(&pdd->dev->kfd->kfd_processes_count);
 		mutex_destroy(&pdd->doorbell_mutex);
 
+		kfree(pdd->vm_fault_exc_data);
 		kfree(pdd);
 		p->pdds[i] = NULL;
 	}


