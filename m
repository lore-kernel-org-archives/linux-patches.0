Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381385;
	b=s9enJUgdzHbdApUJLf6yI8f8G1pwG1rPZr+yCEjMBg4qxADmRpyby5U8mUojKVXswvZ0
	 5+ozNzT8QDOZrKXilysrGJEh2zGsfzRPJYLl3rcT+tQODkQrXwKZQk0UC9AG44HUkAW1t
	 o0/w2n39OenLiVZ3HfSUdKl55wnITmevcgFa9nDbLl9Pu27P9svhuwbqtf8GZKgaSYXn1
	 VGKEPq8qdlzIG4IBSV+qJXih4/K3fEggHvO2tVLVUVrDAzswCV5VuFVCKo6UW/zIrgofG
	 5tonKEAgpNg/GRjj2V/NNjCVMmNMasqLUw41xspGavUn4cnFagiTwpmzbQcvd5AGF9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381385;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WPYfNAT4X3VQ5B92W2u62+mg16ZRNbTyqOSntJSoBDI=;
	b=AOkU42LIAKhNhVfbnVq+GMwd+l8SEwe/mnRF+zq5V9aa5otZILOW3txEOCFOh6/XN6ho
	 afwglEDUSCDVQhWWdtnqjPi4RhUFk5NBhQ7EeRCE8fI/6rUw25diCUJBFyMbAswmWXPm4
	 oK+VAYaiYkh0vyXJf9i9DtE32KfibV14GwPFx+Y/IwM9I80fZVgRNzs0xsecmWh+HoJTQ
	 NkFahncsoTNsvqtWALAhjY4GXjBvzpnk56EFUkhLamaMXZz1yZ8vY3U1zj+YdL2am7nhN
	 N1lxFf/aPzZiBDLRYHkC5FNksxHom6wuGu2v4+8jswaw4oupp01Ihf268RjtRsyGNXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="QGtR6/FR";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AED22606A322;
	Fri,  4 Dec 2026 10:49:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QGtR6/FR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 296931F00897;
	Fri,  4 Dec 2026 10:49:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381385;
	bh=WPYfNAT4X3VQ5B92W2u62+mg16ZRNbTyqOSntJSoBDI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QGtR6/FRz7QbfmH6Y13ID+j74J7DTnPl5DUWe8VFdIm3Jd67QGwhSJBuj/LendDAq
	 4my69Mkza9jwmFu2LXyIYKeFodev6YuldD8uONGwsbbJvhPVm4He4xKvZuQuNljCbH
	 PvP6Nm0Ity/oZTEfK8uEcaJUG85Rd/H0jKV535TU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyuwon Cho <kyuwoncho18@gmail.com>,
	Vincent Donnefort <vdonnefort@google.com>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>
Subject: [PATCH 7.3 681/742] tracing: Take trace_access_lock() in tracing_buffers_ioctl()
Date: Fri,  4 Dec 2026 19:09:05 +0900
Message-ID: <20261204100653.148334199@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Vincent Donnefort <vdonnefort@google.com>

commit 2891516d90b4dc9d41aa55fde08882e40c7c0336 upstream.

tracing_buffers_ioctl() calls ring_buffer_map_get_reader() without
trace_access_lock, breaking concurrent readers. Take trace_access_lock()
around ring_buffer_map_get_reader(), matching the other consuming
readers.

Cc: stable@vger.kernel.org
Fixes: cf9f0f7c4c5b ("tracing: Allow user-space mapping of the ring-buffer")
Reported-by: Kyuwon Cho <kyuwoncho18@gmail.com>
Closes: https://lore.kernel.org/all/179485165154.2547186.6129837870360499372@gmail.com/
Link: https://patch.msgid.link/20261117082932.3441173-1-vdonnefort@google.com
Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
Reviewed-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/trace/trace.c |    8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

--- a/kernel/trace/trace.c
+++ b/kernel/trace/trace.c
@@ -7414,8 +7414,12 @@ static long tracing_buffers_ioctl(struct
 				return err;
 		}
 
-		return ring_buffer_map_get_reader(iter->array_buffer->buffer,
-						  iter->cpu_file);
+		trace_access_lock(iter->cpu_file);
+		err = ring_buffer_map_get_reader(iter->array_buffer->buffer,
+						 iter->cpu_file);
+		trace_access_unlock(iter->cpu_file);
+
+		return err;
 	} else if (cmd) {
 		return -ENOTTY;
 	}


