Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441861;
	b=v+iMgAOpBTOYqYu7h/o+wDlVpnKf8T7MwfMROpnIJw0SPYsKdk6oAAd3oqRSAUrrypF8
	 PSHw/NjRG+j5YmaxnejSVF8bXjt66J2D9JB65+S2ItAySQO4NYPKDX7hW3SYPA+tqSond
	 u/jFSnQ3hzJAddLIqE4Vk768v66zTUq8AKJ9+0Wos96hA8gynfgiKMmYlLfMRJgsujLM+
	 eAwEuVXTXSKXtB4f4P2FD0jF77VBqe3LTHeZQZYKxqLcgZ899tn8UVTKhZAu5ITPrqwf+
	 m5n8qHVTl23B/bgPw0uVGqr7k81cOLrrtwvykhkZ0Q0X5UUWvoz9uuFpOTIbkvyjWKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441861;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZQH7ZyTTmYfUkMN31jbK/2GQIGqoQHYZtnEkfGamySU=;
	b=MpOhB6sv5fritZKpiMNovke5Rmx4VgRKZIaaCtsWOQ7rLk3tJRCf376nZf/hX4QBQLKb
	 pFMgTHnC4gXN65DaSFJ2n9ClwxxaGWwxE5q5TJxHbQ0s/EHHcpwjzOwPUsemlVdk55Xt4
	 mICldtGPLurVpNRQjs6OFTXejBkkPffBiAogfmZgPf2iqc+mabWTxu4S9Qt2xBIHQVnuy
	 2uOrkt8y3Nv3c8Wj5JS2KTR5DgtBAwtT14zqwAcCXs54n4lsJ11DeD/f+TIzI8ncnxtGY
	 +0jZIcmmPIZgrIxfXoOXixSWD/5wV45HPOpdQD5hCYFd+WqzlKPNIx+WFcyfZRoaS1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="2KU8M/Uv";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1AA3606A31D;
	Wed, 16 Dec 2026 17:24:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2KU8M/Uv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7B011F01562;
	Wed, 16 Dec 2026 17:24:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441860;
	bh=ZQH7ZyTTmYfUkMN31jbK/2GQIGqoQHYZtnEkfGamySU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2KU8M/UvTfOEWgBup2/PyUnrXJXoQpvghhY5fbjetXsjphOwuyRLgBZGFPFPEwf+q
	 DPxyvyuh4FIG8hXhFkLjLRlIYaoHqivkzf8b3QzJyIZ1NXVCVkkG6AuT+UMsjvh3uI
	 TUFsJBcXyYu6ATwa7/pcJBt0/keCuFOHSuv2Vj7s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
Subject: [PATCH 6.12 575/747] thermal: intel: hfi: Guard against uninitialised hfi_instance on allocation failure
Date: Wed, 16 Dec 2026 15:50:45 +0100
Message-ID: <20261216145321.204193939@linuxfoundation.org>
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

From: Lee Jones <lee@kernel.org>

commit 8a578fc474fc74d3934a67ecbaaf81e22b2554f4 upstream.

intel_hfi_online() links per-CPU hfi_cpu_info to the package's
hfi_instance before allocating hw_table and local_table, and fails to
clear hfi_instance->hw_table after free_pages_exact() when local_table
allocation fails.  Because the thermal LVT is still unmasked,
intel_hfi_process_event() and hfi_syscore_resume() can then dereference
NULL or freed pointers or operate on uninitialised locks.

Keep info->hfi_instance linked so a DPTI handler CPU can still service
events if a sibling CPU later succeeds in initialising the package
instance, initialise the work item and spinlocks before publishing
hfi_instance->hdr with smp_store_release(), clear hfi_instance->hw_table
after freeing it on error, and check hfi_instance->hdr in
intel_hfi_process_event() and hfi_syscore_resume().

Fixes: 2d74e6319abe ("thermal: intel: hfi: Handle CPU hotplug events")
Closes: https://sashiko.dev/#/bug/linux-02550489-11c2-419c-9a5f-9dfad590b556
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
Link: https://patch.msgid.link/20261208134006.225299-2-lee@kernel.org
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/thermal/intel/intel_hfi.c |   22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

--- a/drivers/thermal/intel/intel_hfi.c
+++ b/drivers/thermal/intel/intel_hfi.c
@@ -270,8 +270,9 @@ void intel_hfi_process_event(__u64 pkg_t
 	 * when receiving an HFI event.
 	 */
 	hfi_instance = info->hfi_instance;
-	if (unlikely(!hfi_instance)) {
-		pr_debug("Received event on CPU %d but instance was null", cpu);
+	/* Pairs with smp_store_release() in init_hfi_instance(). */
+	if (unlikely(!hfi_instance || !smp_load_acquire(&hfi_instance->hdr))) {
+		pr_debug("Received event on CPU %d but instance was not ready", cpu);
 		return;
 	}
 
@@ -343,12 +344,16 @@ static void init_hfi_cpu_index(struct hf
  */
 static void init_hfi_instance(struct hfi_instance *hfi_instance)
 {
+	void *hdr;
+
 	/* The HFI header is below the time-stamp. */
-	hfi_instance->hdr = hfi_instance->local_table +
-			    sizeof(*hfi_instance->timestamp);
+	hdr = hfi_instance->local_table + sizeof(*hfi_instance->timestamp);
 
 	/* The HFI data starts below the header. */
-	hfi_instance->data = hfi_instance->hdr + hfi_features.hdr_size;
+	hfi_instance->data = hdr + hfi_features.hdr_size;
+
+	/* Publish hdr last; pairs with smp_load_acquire() in intel_hfi_process_event(). */
+	smp_store_release(&hfi_instance->hdr, hdr);
 }
 
 /* Caller must hold hfi_instance_lock. */
@@ -469,12 +474,12 @@ void intel_hfi_online(unsigned int cpu)
 	if (!hfi_instance->local_table)
 		goto free_hw_table;
 
-	init_hfi_instance(hfi_instance);
-
 	INIT_DELAYED_WORK(&hfi_instance->update_work, hfi_update_work_fn);
 	raw_spin_lock_init(&hfi_instance->table_lock);
 	raw_spin_lock_init(&hfi_instance->event_lock);
 
+	init_hfi_instance(hfi_instance);
+
 enable:
 	cpumask_set_cpu(cpu, hfi_instance->cpus);
 
@@ -494,6 +499,7 @@ unlock:
 free_hw_table:
 	free_pages_exact(hfi_instance->hw_table,
 			 hfi_features.nr_table_pages << PAGE_SHIFT);
+	hfi_instance->hw_table = NULL;
 	goto unlock;
 }
 
@@ -600,7 +606,7 @@ static void hfi_syscore_resume(void *dat
 	struct hfi_instance *hfi_instance = info->hfi_instance;
 
 	/* No locking needed. There is no concurrency with CPU online. */
-	if (hfi_clients_nr > 0)
+	if (hfi_clients_nr > 0 && hfi_instance && hfi_instance->hdr)
 		hfi_enable_instance(hfi_instance);
 }
 


