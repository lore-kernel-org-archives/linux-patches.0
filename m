Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914093;
	b=v3ckOz7hDqSb9dUOaemFaXHpJy/MRCYa0sBt8zcat1nTstcS1cqy5V3aPbkg/5zg+b2X
	 iREBS9KMM5JTBYp9qrkAE2eZurRKpmWw9Dbz/+FM/T79wOTM7Tr+zoqV93dQwww4Vnggh
	 gOQyb36a3IwgOcV5Ge8jTc8iyLiBgoVz+YE5PuciEDbq2z8M7Hsz7hJEIQmp/NRNXJHo0
	 WJk6qwBENocJ8YmW9KP+3hYPUpel1HLwwHGJ3dS/IxuTIsTzzdDG8lQrc7RZKYdLWczhp
	 d31nJFLY9+P93s6kn38Eklx3xUTRJFUGad/SVgCJ6TEWRT79CSusl90FoaSPUKEDPDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914093;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lXUEf94PC/U5J7k2EMrDBxorHUaHqqk/8zylMAaRTqM=;
	b=pNqkK/H2j0L0t8cgLjQbYdcbRfvqfj8OIC5RunCiV+5BXC3RHQStSi+uQo+uWkIgPD8T
	 ack+jJhVSa/g8tsq1/gvbTxq0PvxGh5xS+AP+c+eWCYgPqPzDEhs/bYedBwO+2AOkzrBV
	 iOmhmh4da83vNW7oAOqCXRCWK9cBvfJzj6R1V+oArlG5UBp9pm2yyNsB7Z0cprBLxYWI4
	 aI6w+J6Eyjj1954iLrFKcGuOLw1kxzIoO/HPE7U5wrUXmrwXSG8aSUfVd0AGq8jPpuRI2
	 mlQl3XOMh6sX9ML5+Z0LLRl8Fjl7VQ8PABDicCFEHYfLrhlYkViP1jvuoAMTbjwbodg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=n1dmP7z7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA150606A32E;
	Thu, 10 Dec 2026 14:48:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=n1dmP7z7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C941F1F00936;
	Thu, 10 Dec 2026 14:48:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914093;
	bh=lXUEf94PC/U5J7k2EMrDBxorHUaHqqk/8zylMAaRTqM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=n1dmP7z7DQ1KFVw8nCYdklN/+iqjDG/fyMiFR5YtxfTmvI/i/EfA0qQVaxompuQz6
	 bEs8bvfo3+aN4/6aNwu6uboERoKmXc8vKt7rIORr591hR0Zvv8D1CLWkMWPtNnDNqf
	 nfYTFEUAovYNSG/YrIb/j2R7KUp/1WrQ/nr+Mnzs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Liam R. Howlett" <Liam.Howlett@oracle.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Vlastimil Babka <vbabka@suse.cz>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 096/592] tools/testing: include maple-shim.c in maple.c
Date: Thu, 10 Dec 2026 14:32:47 +0100
Message-ID: <20261210134034.831382433@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

From: Vlastimil Babka <vbabka@suse.cz>

[ Upstream commit 9f910f7d3d84927c388ede3c8053760a5947973b ]

There's some duplicated code and we are about to add more functionality
in maple-shared.h that we will need in the userspace maple test to be
available, so include it via maple-shim.c

Co-developed-by: Liam R. Howlett <Liam.Howlett@oracle.com>
Signed-off-by: Liam R. Howlett <Liam.Howlett@oracle.com>
Reviewed-by: Suren Baghdasaryan <surenb@google.com>
Signed-off-by: Vlastimil Babka <vbabka@suse.cz>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 tools/testing/radix-tree/maple.c | 12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

diff --git a/tools/testing/radix-tree/maple.c b/tools/testing/radix-tree/maple.c
index 551ae6898c1d2..ce843995f4ec4 100644
--- a/tools/testing/radix-tree/maple.c
+++ b/tools/testing/radix-tree/maple.c
@@ -8,14 +8,6 @@
  * difficult to handle in kernel tests.
  */
 
-#define CONFIG_DEBUG_MAPLE_TREE
-#define CONFIG_MAPLE_SEARCH
-#define MAPLE_32BIT (MAPLE_NODE_SLOTS > 31)
-#include "test.h"
-#include <stdlib.h>
-#include <time.h>
-#include <linux/init.h>
-
 #define module_init(x)
 #define module_exit(x)
 #define MODULE_AUTHOR(x)
@@ -23,7 +15,9 @@
 #define MODULE_LICENSE(x)
 #define dump_stack()	assert(0)
 
-#include "../../../lib/maple_tree.c"
+#include "test.h"
+
+#include "../shared/maple-shim.c"
 #include "../../../lib/test_maple_tree.c"
 
 #define RCU_RANGE_COUNT 1000
-- 
2.53.0



