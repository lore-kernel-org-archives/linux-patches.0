Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869660;
	b=mkw7dB/AtKmYabh9DEfTY3u/riyP1pIZYVJy+yzUCNB+fuTdPuS0ZaW0upH6LpgTM3uQ
	 DMaEurjUK9Z15UL2fV3FX87sLhYK9qK2LMRDojVdcdjMefQPy+TYO6f7nQwDz0T3CaGuu
	 pxH6cYOz9GY7NBnfHcoO406UjP5MY43vggQumABuOf96mYaQpoznYRP8xBiXHCmH1bCK/
	 dFznttAJslkuFNzfB7KsqtFhChYhV7Xb2NM/XfnkRYVGPqKOh2EMMxkGupiOnkvX92bOk
	 6UqVVAeBFBz/a5HFXrYRboByMm0fY4iXDpCF7E9xZ/Sr/voTJsb3XcKcjeuK3BWKVhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869660;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+Ddo7nA/wxkkXsg78OHke89yt0CaiWC2d41jRdlQU+I=;
	b=xSDHJYY6+rSYSyPOK1PIuakrD3VfarHyRg/wN92fEGSO5zWCOc7/8JZM8ci1a+Q98DzF
	 MjanWbpWj3jUf7D45rHh2VO7mQ7+trzyYSDqhg3EpNvBpdxa6HnHgu6FdtKpXgbD81ojE
	 n/rIBk0ZgnfnbnuoWC5O/qg6szIP040ps9vF9Te4gor9emEddKw9h6AVR8UFeKHoxWDXf
	 Fl+4X4yD7mQ8kSwyUDwb/QgvYbW4UWgdgYXxCL3UXvciqQeBeeVrkl4oNftPK9vEP//cD
	 l7HjczYtbB4kT0diyO0icxBo+ZvXXzdgXr0QOAGz1SccIsG7WyNFJo9uH9HvvJ3EgUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UryoALZs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7835C606A31A;
	Mon, 21 Dec 2026 16:14:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UryoALZs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D909F1F000D9;
	Mon, 21 Dec 2026 16:14:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869660;
	bh=+Ddo7nA/wxkkXsg78OHke89yt0CaiWC2d41jRdlQU+I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UryoALZsBNMTJmzV8pAruMrXMFoG/kPT+5cJzYAHrWqV6c4buQjo4gnoknTkCPNyR
	 JNphqfiY4eCTBqnck7eef6+5KiB9p+cVyxIvLLsQAcaUa8MZhG5Bac884MM3WGYtCo
	 C4VxDwK1gxhGwKcmijziaCSaKnIfkgeNz7axcO78=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 123/336] watchdog: octeon-wdt: Serialise countdown and IRQ state with per-CPU raw spinlock
Date: Mon, 21 Dec 2026 16:51:04 +0100
Message-ID: <20261221155106.194584398@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

[ Upstream commit eea65827b92bef91daa37fa434ccc5b97652cc4e ]

octeon_wdt_poke_irq() runs in hardirq context (IRQF_NO_THREAD) and
updates per_cpu_countdown[], disables the watchdog IRQ, and clears
irq_enabled_cpus without locking.  Concurrently, octeon_wdt_ping()
writes per_cpu_countdown[] and tests irq_enabled_cpus in process
context.  This allows octeon_wdt_ping() to miss the cleared bit and
leave the watchdog IRQ permanently disabled, or lose a countdown reset.

Protect per-CPU countdown and IRQ-enable state with a per-CPU
raw_spinlock_t across the IRQ handler, ping, and CPU hotplug callbacks
so hardirq handlers on different CPUs never contend with one another,
use READ_ONCE()/WRITE_ONCE() for do_countdown and countdown_reset,
defer enable_irq() and panic() until after the lock is released, and
guard online-CPU iterations with cpus_read_lock().

Fixes: 4c076fb41ac9 ("WATCHDOG: Add watchdog driver for OCTEON SOCs")
Closes: https://sashiko.dev/#/bug/linux-1d98fa88-4055-42e9-b51b-69f0073793a8
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
Link: https://patch.msgid.link/20261208125014.4059679-4-lee@kernel.org
[groeck: Dropped panic_on_timeout handling, to be introduced in 7.5]
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
[ sashal: Adjusted the include context because the driver still uses __MODULE_STRING() instead of __stringify(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/watchdog/octeon-wdt-main.c | 59 ++++++++++++++++++++++++------
 1 file changed, 47 insertions(+), 12 deletions(-)

diff --git a/drivers/watchdog/octeon-wdt-main.c b/drivers/watchdog/octeon-wdt-main.c
index 0615bb8160821..b695fad0ed154 100644
--- a/drivers/watchdog/octeon-wdt-main.c
+++ b/drivers/watchdog/octeon-wdt-main.c
@@ -55,6 +55,8 @@
 #include <linux/cpu.h>
 #include <linux/irq.h>
 #include <linux/irqdomain.h>
+#include <linux/percpu.h>
+#include <linux/spinlock.h>
 
 #include <asm/mipsregs.h>
 #include <asm/uasm.h>
@@ -84,6 +86,7 @@ static unsigned int countdown_reset;
 static unsigned int per_cpu_countdown[NR_CPUS];
 
 static cpumask_t irq_enabled_cpus;
+static DEFINE_PER_CPU(raw_spinlock_t, octeon_wdt_lock);
 
 #define WD_TIMO 60			/* Default heartbeat = 60 seconds */
 
@@ -132,8 +135,11 @@ static irqreturn_t octeon_wdt_poke_irq(int cpl, void *dev_id)
 	int cpu = raw_smp_processor_id();
 	unsigned int core = cpu2core(cpu);
 	int node = cpu_to_node(cpu);
+	raw_spinlock_t *lock = per_cpu_ptr(&octeon_wdt_lock, cpu);
+	unsigned long flags;
 
-	if (do_countdown) {
+	raw_spin_lock_irqsave(lock, flags);
+	if (READ_ONCE(do_countdown)) {
 		if (per_cpu_countdown[cpu] > 0) {
 			/* We're alive, poke the watchdog */
 			cvmx_write_csr_node(node, CVMX_CIU_PP_POKEX(core), 1);
@@ -147,6 +153,8 @@ static irqreturn_t octeon_wdt_poke_irq(int cpl, void *dev_id)
 		/* Not open, just ping away... */
 		cvmx_write_csr_node(node, CVMX_CIU_PP_POKEX(core), 1);
 	}
+	raw_spin_unlock_irqrestore(lock, flags);
+
 	return IRQ_HANDLED;
 }
 
@@ -327,6 +335,8 @@ static int octeon_wdt_cpu_pre_down(unsigned int cpu)
 	unsigned int core;
 	int node;
 	union cvmx_ciu_wdogx ciu_wdog;
+	raw_spinlock_t *lock = per_cpu_ptr(&octeon_wdt_lock, cpu);
+	unsigned long flags;
 
 	core = cpu2core(cpu);
 
@@ -340,6 +350,11 @@ static int octeon_wdt_cpu_pre_down(unsigned int cpu)
 	cvmx_write_csr_node(node, CVMX_CIU_WDOGX(core), ciu_wdog.u64);
 
 	free_irq(octeon_wdt_cpu_to_irq(cpu), octeon_wdt_poke_irq);
+
+	raw_spin_lock_irqsave(lock, flags);
+	cpumask_clear_cpu(cpu, &irq_enabled_cpus);
+	raw_spin_unlock_irqrestore(lock, flags);
+
 	return 0;
 }
 
@@ -351,6 +366,8 @@ static int octeon_wdt_cpu_online(unsigned int cpu)
 	int node;
 	struct irq_domain *domain;
 	int hwirq;
+	raw_spinlock_t *lock = per_cpu_ptr(&octeon_wdt_lock, cpu);
+	unsigned long flags;
 
 	core = cpu2core(cpu);
 	node = cpu_to_node(cpu);
@@ -361,7 +378,10 @@ static int octeon_wdt_cpu_online(unsigned int cpu)
 	ciu_wdog.u64 = 0;
 	cvmx_write_csr_node(node, CVMX_CIU_WDOGX(core), ciu_wdog.u64);
 
-	per_cpu_countdown[cpu] = countdown_reset;
+	raw_spin_lock_irqsave(lock, flags);
+	per_cpu_countdown[cpu] = READ_ONCE(countdown_reset);
+	cpumask_set_cpu(cpu, &irq_enabled_cpus);
+	raw_spin_unlock_irqrestore(lock, flags);
 
 	if (octeon_has_feature(OCTEON_FEATURE_CIU3)) {
 		/* Must get the domain for the watchdog block */
@@ -384,8 +404,6 @@ static int octeon_wdt_cpu_online(unsigned int cpu)
 		irq_set_affinity(irq, cpumask_of(cpu));
 	}
 
-	cpumask_set_cpu(cpu, &irq_enabled_cpus);
-
 	/* Poke the watchdog to clear out its state */
 	cvmx_write_csr_node(node, CVMX_CIU_PP_POKEX(core), 1);
 
@@ -407,18 +425,30 @@ static int octeon_wdt_ping(struct watchdog_device __always_unused *wdog)
 	if (disable)
 		return 0;
 
+	cpus_read_lock();
 	for_each_online_cpu(cpu) {
+		raw_spinlock_t *lock = per_cpu_ptr(&octeon_wdt_lock, cpu);
+		unsigned int reset = READ_ONCE(countdown_reset);
+		unsigned long flags;
+		bool reenable = false;
+
 		coreid = cpu2core(cpu);
 		node = cpu_to_node(cpu);
 		cvmx_write_csr_node(node, CVMX_CIU_PP_POKEX(coreid), 1);
-		per_cpu_countdown[cpu] = countdown_reset;
-		if ((countdown_reset || !do_countdown) &&
+
+		raw_spin_lock_irqsave(lock, flags);
+		per_cpu_countdown[cpu] = reset;
+		if ((reset || !READ_ONCE(do_countdown)) &&
 		    !cpumask_test_cpu(cpu, &irq_enabled_cpus)) {
-			/* We have to enable the irq */
-			enable_irq(octeon_wdt_cpu_to_irq(cpu));
 			cpumask_set_cpu(cpu, &irq_enabled_cpus);
+			reenable = true;
 		}
+		raw_spin_unlock_irqrestore(lock, flags);
+
+		if (reenable)
+			enable_irq(octeon_wdt_cpu_to_irq(cpu));
 	}
+	cpus_read_unlock();
 	return 0;
 }
 
@@ -443,7 +473,7 @@ static void octeon_wdt_calc_parameters(int t)
 	 * then to the nmi, so we subtract them off.
 	 */
 
-	countdown_reset = periods > 2 ? periods - 2 : 0;
+	WRITE_ONCE(countdown_reset, periods > 2 ? periods - 2 : 0);
 	heartbeat = t;
 	timeout_cnt = ((octeon_get_io_clock_rate() / divisor) * timeout_sec) >> 8;
 }
@@ -464,6 +494,7 @@ static int octeon_wdt_set_timeout(struct watchdog_device *wdog,
 	if (disable)
 		return 0;
 
+	cpus_read_lock();
 	for_each_online_cpu(cpu) {
 		coreid = cpu2core(cpu);
 		node = cpu_to_node(cpu);
@@ -474,6 +505,7 @@ static int octeon_wdt_set_timeout(struct watchdog_device *wdog,
 		cvmx_write_csr_node(node, CVMX_CIU_WDOGX(coreid), ciu_wdog.u64);
 		cvmx_write_csr_node(node, CVMX_CIU_PP_POKEX(coreid), 1);
 	}
+	cpus_read_unlock();
 	octeon_wdt_ping(wdog); /* Get the irqs back on. */
 	return 0;
 }
@@ -481,13 +513,13 @@ static int octeon_wdt_set_timeout(struct watchdog_device *wdog,
 static int octeon_wdt_start(struct watchdog_device *wdog)
 {
 	octeon_wdt_ping(wdog);
-	do_countdown = 1;
+	WRITE_ONCE(do_countdown, 1);
 	return 0;
 }
 
 static int octeon_wdt_stop(struct watchdog_device *wdog)
 {
-	do_countdown = 0;
+	WRITE_ONCE(do_countdown, 0);
 	octeon_wdt_ping(wdog);
 	return 0;
 }
@@ -518,7 +550,10 @@ static enum cpuhp_state octeon_wdt_online;
  */
 static int __init octeon_wdt_init(void)
 {
-	int ret;
+	int cpu, ret;
+
+	for_each_possible_cpu(cpu)
+		raw_spin_lock_init(per_cpu_ptr(&octeon_wdt_lock, cpu));
 
 	octeon_wdt_bootvector = cvmx_boot_vector_get();
 	if (!octeon_wdt_bootvector) {
-- 
2.53.0



