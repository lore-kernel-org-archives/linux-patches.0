Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439309;
	b=K5cuRViJiMQfxaejS6NaCU7FniSSPE99uMybAUEiND/dXcCfg7ISvumzQDqUtTsuqbm2
	 RHRb6S5X35MH1i2dF7UQWvu5XEVzT9ZriNb23bYjWq2YVVbfKsSWlJmbPn56h1tIUR939
	 vMk08MlUAtiyU7kVA2XqrCc/iVJYc7gprNEJ48OJqku2pHDcqS1ourJn7Z9DWsTWgfHSX
	 T9a+50Evoxpb4dYeMMLRCjwXblVcp4sQ01B+gkSwsNmXUoOZkw5ZpAEJx+TrEftnkNVK5
	 0sPUup1CGqYZLzFryna7vR1tNtDvH4ddj+yFMculJTvFtP0eVVNdqYrxZu93LtEWj+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439309;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=N65o3yX2VkliZc8ovcKyfJ65KoPnr1P9d1dStOAnQ9E=;
	b=Nk4XgnJIoLLcg+JhmVzfPwN5DleLd6WG+wD8MPSTBrvReKk+FjM4Zz74JHcdfVXvB7rO
	 GzA0LfwFxleXwa2C+O+SG91I9mQhy/R0RTpAW977gjxOGQ3ypvig1mIDLX5zk68ecEb/9
	 K9MJlrclMHIc5qgghveIWuPyjIMEpLgfBEm+n3p0HN6VALXlBuONpIQnFQewKo33UJwYa
	 9YohT/pF+TixJ141HKiPIOmySVqaKTHXIXgJRU/Ciz2DAwpT+HVwVAPf2rFOhvclEW53B
	 Ua2NM4Om+gbJu6vjTwSEvkwFWjRdqO2cbjYCxoA6uWkx/WkDN99p4PZFDykC2kS8UxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fhPIXVR1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51E9C606A31D;
	Wed, 16 Dec 2026 16:41:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fhPIXVR1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1AF61F00936;
	Wed, 16 Dec 2026 16:41:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439309;
	bh=N65o3yX2VkliZc8ovcKyfJ65KoPnr1P9d1dStOAnQ9E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fhPIXVR1qgi4snPWrPlZ8PWKwkudE6VmJZ0PKAGDYnDPSwLoRBE7Mo/1zRPpjGTVp
	 44j5vgeuo3IFz2iTsgTC8rYDVR2dgATENC4e+cuZRK7PVrDucHHojhSPTdXEYiX103
	 L6LLsKaKuimJVQ7Bhp9NQ4+y7ROypiiMINCIE830=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
Subject: [PATCH 6.18 652/986] thermal: intel: hfi: Guard against uninitialised hfi_instance on allocation failure
Date: Wed, 16 Dec 2026 15:48:31 +0100
Message-ID: <20261216145344.526546457@linuxfoundation.org>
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
 


